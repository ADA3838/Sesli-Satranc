import java.nio.ByteBuffer
import java.nio.ByteOrder

plugins {
    id("com.android.application")
    kotlin("android")
}

android {
    namespace = "com.adayazilim.seslisatranc"
    compileSdk = 36
    defaultConfig {
        applicationId = "com.adayazilim.seslisatranc"
        minSdk = 26
        targetSdk = 36
        versionCode = 6
        versionName = "1.0"
        ndk { abiFilters += "arm64-v8a" }
    }
    signingConfigs {
        // İmza dosyası depoda durmaz. app/deneme.keystore varsa deneme sürümü onunla imzalanır,
        // yoksa bilgisayarın kendi deneme imzası kullanılır.
        val deneme = file("deneme.keystore")
        if (deneme.exists()) getByName("debug") { storeFile = deneme }
        // Mağaza imzası: anahtarın yeri ve parolaları yalnız bilgisayarın ~/.gradle/gradle.properties dosyasında durur.
        val anahtar = providers.gradleProperty("SESLI_SATRANC_ANAHTAR").orNull
        if (anahtar != null) create("release") {
            storeFile = file(anahtar)
            storePassword = providers.gradleProperty("SESLI_SATRANC_PAROLA").get()
            keyAlias = providers.gradleProperty("SESLI_SATRANC_AD").get()
            keyPassword = providers.gradleProperty("SESLI_SATRANC_ANAHTAR_PAROLA").get()
        }
    }
    buildTypes { release { signingConfig = signingConfigs.findByName("release") } }
    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_11
        targetCompatibility = JavaVersion.VERSION_11
    }
    // Stockfish ayrı bir program olarak çalışır; telefona dosya olarak açılması gerekir.
    packaging { jniLibs { useLegacyPackaging = true; keepDebugSymbols += "**/libstockfish.so" } }
    testOptions { unitTests.isIncludeAndroidResources = true }
}

kotlin { compilerOptions { jvmTarget = org.jetbrains.kotlin.gradle.dsl.JvmTarget.JVM_11 } }

dependencies {
    implementation(project(":cekirdek"))
    implementation("com.android.billingclient:billing:8.3.0")
    testImplementation("junit:junit:4.13.2")
    testImplementation("org.robolectric:robolectric:4.16")
}

tasks.withType<Test> { inputs.property("stockfish", System.getenv("STOCKFISH") ?: "") }

// Eski Stockfish dosyası 16 KB bellek sayfalı telefonlarda açılmaz, Play de kabul etmez: stockfish-derle.sh yenisini yapar.
tasks.register("stockfishDenetle") {
    val dosya = file("src/main/jniLibs/arm64-v8a/libstockfish.so")
    inputs.file(dosya)
    doLast {
        val b = ByteBuffer.wrap(dosya.inputStream().use { it.readNBytes(4096) }).order(ByteOrder.LITTLE_ENDIAN)
        val bas = b.getLong(32).toInt()
        val uygun = (0 until b.getShort(56)).all { i ->
            val p = bas + i * b.getShort(54)
            b.getInt(p) != 1 || b.getLong(p + 48) >= 16384
        }
        if (!uygun) throw GradleException("libstockfish.so 16 KB sayfaya uygun değil. Önce ./stockfish-derle.sh çalıştır.")
    }
}
tasks.matching { it.name == "preReleaseBuild" }.configureEach { dependsOn("stockfishDenetle") }
