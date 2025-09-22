allprojects {
    repositories {
        google()
        mavenCentral()
    }
    beforeEvaluate {
        project.plugins.withId("com.android.library") {
            (project.extensions.getByName("android") as com.android.build.gradle.LibraryExtension).apply {
                compileSdkVersion(34)
            }
        }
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
