import AVFoundation
import SatrancCekirdek
import Speech
import UIKit

/// Türkçe konuşur ve dinler.
@MainActor
final class Voice: NSObject, AVSpeechSynthesizerDelegate {
  enum Failure: Error { case notAllowed, notSupported, unavailable }

  private let settings = AppSettings.shared
  private let synthesizer = AVSpeechSynthesizer()
  private var speaking: CheckedContinuation<Void, Never>?
  private var utteranceID: ObjectIdentifier?

  private let recognizer = SFSpeechRecognizer(locale: Locale(identifier: "tr-TR"))
  private var audio: AVAudioEngine?
  private var request: SFSpeechAudioBufferRecognitionRequest?
  private var task: SFSpeechRecognitionTask?
  private var hearing: CheckedContinuation<[String], Never>?
  private var heard: [String] = []
  /// Kişinin son duyulduğu an; oyun saati burada durur.
  private(set) var heardAt = Date()
  private var silence: Task<Void, Never>?
  private var pause: (String) -> Double = { _ in 1.2 }
  private var isOpen = false

  /// nil değilse mikrofon bu söz duyulana kadar kapanmaz.
  private var isMatch: ((_ texts: [String], _ isSettled: Bool) -> Bool)?
  private var latest: [String] = []
  private var renewedAt = Date()
  private var failures = 0
  private static let maxFailures = 5

  /// Ses tanımaya beklenen sözcükleri bildirir.
  var expected: [String] = []

  override init() {
    super.init()
    synthesizer.delegate = self
  }

  func prepare() throws {
    let session = AVAudioSession.sharedInstance()
    try session.setCategory(.playAndRecord, mode: .default, options: [.defaultToSpeaker])
    try session.setAllowHapticsAndSystemSoundsDuringRecording(true)
    try session.setActive(true)
    NotificationCenter.default.addObserver(
      self, selector: #selector(interrupted), name: AVAudioSession.interruptionNotification,
      object: nil)
    NotificationCenter.default.addObserver(
      self, selector: #selector(audioChanged), name: .AVAudioEngineConfigurationChange, object: nil)
  }

  /// Kulaklık takıldı ya da çıktı, ses motoru durdu: uzun bekleme sağır kalmasın.
  @objc private nonisolated func audioChanged() {
    Task { @MainActor in
      if self.isMatch != nil, self.audio?.isRunning != true { self.renew() }
    }
  }

  /// Uygulama öne dönünce ya da telefon görüşmesi bitince.
  func resume() { try? AVAudioSession.sharedInstance().setActive(true) }

  /// Telefon ya da Siri araya girdi: yarım kalan söz uygulamayı bekletmesin.
  @objc private nonisolated func interrupted(_ note: Notification) {
    let type = note.userInfo?[AVAudioSessionInterruptionTypeKey] as? UInt
    let isBeginning = type == AVAudioSession.InterruptionType.began.rawValue
    Task { @MainActor in
      if isBeginning {
        self.discardListening()
        self.stopSpeaking()
      } else {
        self.resume()
      }
    }
  }

  // MARK: Konuşma

  func say(_ text: String) async {
    stopSpeaking()
    let utterance = AVSpeechUtterance(string: Phrases.spoken(text))
    utterance.voice = AVSpeechSynthesisVoice(language: "tr-TR")
    utterance.rate = settings.speed.rate
    // VoiceOver açıkken de uygulama kendi sesiyle konuşur.
    utterance.prefersAssistiveTechnologySettings = false
    let id = ObjectIdentifier(utterance)
    utteranceID = id
    // Sistem "bitti" bildirimini kaçırırsa uygulama konuşuyor sanılıp saat donmasın.
    let watch: Task<Void, Error> = Task { [weak self] in
      while true {
        try await Task.sleep(nanoseconds: 1_000_000_000)
        guard let self, self.utteranceID == id, self.speaking != nil else { return }
        if !self.synthesizer.isSpeaking || self.synthesizer.isPaused {
          self.stopSpeaking()
          return
        }
      }
    }
    await withCheckedContinuation { continuation in
      speaking = continuation
      synthesizer.speak(utterance)
    }
    watch.cancel()
  }

  /// Söz anlaşılmadı: konuşmadan, kısa bir ses ve titreşimle.
  func signalUnclear() {
    buzz()
    signal(1053)
  }

  func buzz() {
    if settings.hasVibration { UINotificationFeedbackGenerator().notificationOccurred(.warning) }
  }

  private func signal(_ sound: SystemSoundID) {
    if settings.hasSignals { AudioServicesPlaySystemSound(sound) }
  }

  func stopSpeaking() {
    synthesizer.stopSpeaking(at: .immediate)
    finishSpeaking()
  }

  private func finishSpeaking() {
    speaking?.resume()
    speaking = nil
  }

  nonisolated func speechSynthesizer(
    _ synthesizer: AVSpeechSynthesizer, didFinish utterance: AVSpeechUtterance
  ) { ended(ObjectIdentifier(utterance)) }

  nonisolated func speechSynthesizer(
    _ synthesizer: AVSpeechSynthesizer, didCancel utterance: AVSpeechUtterance
  ) { ended(ObjectIdentifier(utterance)) }

  /// Bir öncekinin gecikmiş bildirimi yenisini bitirmesin.
  private nonisolated func ended(_ id: ObjectIdentifier) {
    Task { @MainActor in if id == self.utteranceID { self.finishSpeaking() } }
  }

  // MARK: Dinleme

  /// Mikrofonu açar, kişi susunca kendisi kapatır. pause: duyulan söze göre beklenecek sessizlik.
  /// Duyulanın olası yazımlarını en olasıdan başlayarak döndürür; bir şey duyulmadıysa boştur.
  func listen(pause: @escaping (String) -> Double) async throws -> [String] {
    let (recognizer, request) = try await openMicrophone()
    self.pause = pause
    return await withCheckedContinuation { continuation in
      hearing = continuation
      startTask(request, with: recognizer)
      endAfter(seconds: 7)
    }
  }

  /// Susulunca kapanmaz: beklenen söz duyulana kadar süre sınırı olmadan, sessizce bekler.
  /// isSettled: kişi sustu mu. Boş dönerse bekleme kesilmiştir.
  func wait(until isMatch: @escaping (_ texts: [String], _ isSettled: Bool) -> Bool) async throws
    -> [String]
  {
    let (recognizer, request) = try await openMicrophone()
    if Task.isCancelled {
      stopListening()
      return []
    }
    self.isMatch = isMatch
    latest = []
    renewedAt = Date()
    failures = 0
    let texts = await withCheckedContinuation {
      (continuation: CheckedContinuation<[String], Never>) in
      hearing = continuation
      startTask(request, with: recognizer)
      renewAfter(seconds: 50)
    }
    if failures >= Self.maxFailures { throw Failure.unavailable }
    return texts
  }

  private func openMicrophone() async throws
    -> (SFSpeechRecognizer, SFSpeechAudioBufferRecognitionRequest)
  {
    stopSpeaking()
    stopListening()
    guard await Self.askPermission() else { throw Failure.notAllowed }
    guard let recognizer else { throw Failure.notSupported }
    guard recognizer.isAvailable else { throw Failure.unavailable }

    let request = makeRequest(for: recognizer)
    let audio = try Self.openAudio(feeding: request)

    // İşaret mikrofon açıldıktan sonra verilir: hemen konuşanın ilk sözü, çoğu kez "at", kaçmasın.
    if settings.hasVibration { UIImpactFeedbackGenerator(style: .medium).impactOccurred() }
    signal(1113)  // kısa "dinliyorum" sesi

    self.audio = audio
    isOpen = true
    self.request = request
    heard = []
    heardAt = Date()
    return (recognizer, request)
  }

  private func makeRequest(for recognizer: SFSpeechRecognizer)
    -> SFSpeechAudioBufferRecognitionRequest
  {
    let request = SFSpeechAudioBufferRecognitionRequest()
    request.shouldReportPartialResults = true
    request.contextualStrings = expected
    // Ses telefondan çıkmasın; bu dil telefonda yoksa Apple'ın sunucusu kullanılır.
    request.requiresOnDeviceRecognition = recognizer.supportsOnDeviceRecognition
    return request
  }

  private static func openAudio(feeding request: SFSpeechAudioBufferRecognitionRequest) throws
    -> AVAudioEngine
  {
    let audio = AVAudioEngine()
    let format = audio.inputNode.outputFormat(forBus: 0)
    guard format.sampleRate > 0, format.channelCount > 0 else { throw Failure.unavailable }
    feed(request, from: audio.inputNode, format: format)
    audio.prepare()
    try audio.start()
    return audio
  }

  private func startTask(
    _ request: SFSpeechAudioBufferRecognitionRequest, with recognizer: SFSpeechRecognizer
  ) {
    task = Self.recognize(request, with: recognizer) { [weak self] texts, isDone in
      Task { @MainActor in self?.received(texts, isDone: isDone, for: request) }
    }
  }

  /// Duyulanı kullanmadan kapatır.
  func discardListening() {
    heard = []
    stopListening()
  }

  func stopListening() {
    isOpen = false
    isMatch = nil
    silence?.cancel()
    audio?.stop()
    audio?.inputNode.removeTap(onBus: 0)
    request?.endAudio()
    task?.cancel()
    audio = nil
    request = nil
    task = nil
    hearing?.resume(returning: heard)
    hearing = nil
  }

  private func received(
    _ texts: [String], isDone: Bool, for source: SFSpeechAudioBufferRecognitionRequest
  ) {
    guard source === request else { return }
    if let isMatch {
      waited(texts, isDone: isDone, isMatch: isMatch)
      return
    }
    if !texts.isEmpty, texts != heard {
      heard = texts
      heardAt = Date()
      // Mikrofon kapandıysa bu, son sonuçtur; yeniden beklenmez.
      if isOpen { endAfter(seconds: pause(texts[0])) }
    }
    if isDone { stopListening() }
  }

  private func waited(
    _ texts: [String], isDone: Bool, isMatch: ([String], Bool) -> Bool
  ) {
    if !texts.isEmpty, isMatch(texts, isDone) {
      heard = texts
      stopListening()
    } else if isDone {
      // Tanıma kendiliğinden bitti; art arda hemen bitiyorsa çalışmıyordur.
      failures = Date().timeIntervalSince(renewedAt) < 1 ? failures + 1 : 0
      if failures >= Self.maxFailures { stopListening() } else { renewAfter(seconds: 0.3) }
    } else if !texts.isEmpty, texts != latest {
      latest = texts
      renewAfter(seconds: 1)
    }
  }

  /// Bir tanıma isteği en çok bir dakika sürebilir ve başka sözler birikir: arada sessizce yenilenir.
  private func renewAfter(seconds: Double) {
    silence?.cancel()
    silence = Task { [weak self] in
      try? await Task.sleep(nanoseconds: UInt64(seconds * 1_000_000_000))
      if !Task.isCancelled { self?.renew() }
    }
  }

  private func renew() {
    guard let isMatch else { return }
    if !latest.isEmpty, isMatch(latest, true) {
      heard = latest
      stopListening()
      return
    }
    guard let recognizer, recognizer.isAvailable else { return giveUp() }
    let new = makeRequest(for: recognizer)
    request?.endAudio()
    task?.cancel()
    request = new
    latest = []
    renewedAt = Date()
    audio?.inputNode.removeTap(onBus: 0)
    if let audio, audio.isRunning {
      Self.feed(new, from: audio.inputNode, format: audio.inputNode.outputFormat(forBus: 0))
    } else {
      guard let opened = try? Self.openAudio(feeding: new) else { return giveUp() }
      audio = opened
    }
    startTask(new, with: recognizer)
    renewAfter(seconds: 50)
  }

  private func giveUp() {
    failures = Self.maxFailures
    stopListening()
  }

  /// Bu süre içinde yeni bir şey duyulmazsa dinleme biter.
  private func endAfter(seconds: Double) {
    silence?.cancel()
    silence = Task { [weak self] in
      try? await Task.sleep(nanoseconds: UInt64(seconds * 1_000_000_000))
      if !Task.isCancelled { self?.finishRequest() }
    }
  }

  /// Son ve en doğru sonucu ister; yarım saniyede gelmezse eldekini kullanır.
  private func finishRequest() {
    isOpen = false
    audio?.stop()
    audio?.inputNode.removeTap(onBus: 0)
    request?.endAudio()
    signal(1114)  // kısa "mikrofon kapandı" sesi
    silence = Task { [weak self] in
      try? await Task.sleep(nanoseconds: 500_000_000)
      if !Task.isCancelled { self?.stopListening() }
    }
  }

  // Aşağıdakilerin geri çağrıları ana iş parçacığında gelmez.

  private nonisolated static func feed(
    _ request: SFSpeechAudioBufferRecognitionRequest, from node: AVAudioInputNode,
    format: AVAudioFormat
  ) {
    node.installTap(onBus: 0, bufferSize: 1024, format: format) { buffer, _ in
      request.append(buffer)
    }
  }

  private nonisolated static func recognize(
    _ request: SFSpeechRecognitionRequest, with recognizer: SFSpeechRecognizer,
    onResult: @escaping @Sendable ([String], Bool) -> Void
  ) -> SFSpeechRecognitionTask {
    recognizer.recognitionTask(with: request) { result, error in
      let texts = result?.transcriptions.prefix(5).map(\.formattedString) ?? []
      onResult(texts, error != nil || result?.isFinal == true)
    }
  }

  /// Sormadan bakar.
  static var hasPermission: Bool {
    SFSpeechRecognizer.authorizationStatus() == .authorized
      && AVAudioSession.sharedInstance().recordPermission == .granted
  }

  /// Daha önce yanıtlandıysa pencere açılmaz. false: ikisinden biri verilmedi.
  nonisolated static func askPermission() async -> Bool {
    let speech = await withCheckedContinuation {
      (continuation: CheckedContinuation<SFSpeechRecognizerAuthorizationStatus, Never>) in
      SFSpeechRecognizer.requestAuthorization { continuation.resume(returning: $0) }
    }
    guard speech == .authorized else { return false }
    return await withCheckedContinuation { (continuation: CheckedContinuation<Bool, Never>) in
      AVAudioSession.sharedInstance().requestRecordPermission { continuation.resume(returning: $0) }
    }
  }
}
