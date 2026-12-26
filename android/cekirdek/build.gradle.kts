plugins { kotlin("jvm") }

java {
    sourceCompatibility = JavaVersion.VERSION_11
    targetCompatibility = JavaVersion.VERSION_11
}
kotlin { compilerOptions { jvmTarget = org.jetbrains.kotlin.gradle.dsl.JvmTarget.JVM_11 } }

dependencies { testImplementation("junit:junit:4.13.2") }

tasks.test {
    testLogging { events("passed", "failed", "skipped") }
    inputs.property("stockfish", System.getenv("STOCKFISH") ?: "")
}
