
allprojects {
    repositories {
        google()
        mavenCentral()
    }
}

extra.set("compileSdkVersion", 33)
extra.set("minSdkVersion", 23)
extra.set("targetSdkVersion", 33)



val newBuildDir: Directory = rootProject.layout.buildDirectory.dir("../../build").get()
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
