plugins {
    id("com.android.application")
    kotlin("android")
}

android {
    namespace = "tr.deneme.seslisatranc"
    compileSdk = 36
    defaultConfig {
        applicationId = "tr.deneme.seslisatranc"
        minSdk = 26
        targetSdk = 36
        versionCode = 1
        versionName = "0.1"
        ndk { abiFilters += "arm64-v8a" }
    }
    signingConfigs {
        // İmza dosyası depoda durmaz. app/deneme.keystore varsa deneme sürümü onunla imzalanır,
        // yoksa bilgisayarın kendi deneme imzası kullanılır.
        val deneme = file("deneme.keystore")
        if (deneme.exists()) getByName("debug") { storeFile = deneme }
    }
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
    testImplementation("junit:junit:4.13.2")
    testImplementation("org.robolectric:robolectric:4.16")
}

tasks.withType<Test> { inputs.property("stockfish", System.getenv("STOCKFISH") ?: "") }
