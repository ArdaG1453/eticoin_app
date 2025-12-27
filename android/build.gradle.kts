allprojects {
    repositories {
        google()
        mavenCentral()
    }
}

val newBuildDir: Directory =
    rootProject.layout.buildDirectory
        .dir("../../build")
        .get()
rootProject.layout.buildDirectory.value(newBuildDir)

subprojects {
    val newSubprojectBuildDir: Directory = newBuildDir.dir(project.name)
    project.layout.buildDirectory.value(newSubprojectBuildDir)
}
subprojects {
    project.evaluationDependsOn(":app")
}

tasks.register<Delete>("clean") {
    delete(rootProject.layout.buildDirectory)
}
// android/app/build.gradle.kts dosyasının en altına ekleyin
plugins {
    // Diğer eklentiler burada...
    // Kotlin/Script yapısında bu şekilde tanımlanır:
    id("com.google.gms.google-services") version "4.4.0" apply false
}