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

// REMOVED: evaluationDependsOn block that was causing the crash

subprojects {
    plugins.withId("com.android.application") {
        configureAndroidNamespace(project)
    }
    plugins.withId("com.android.library") {
        configureAndroidNamespace(project)
    }
}

fun configureAndroidNamespace(project: Project) {
    val android = project.extensions.findByName("android") as? com.android.build.gradle.BaseExtension
    if (android != null && android.namespace == null) {
        android.namespace = project.group.toString()
    }
}

tasks.register<Delete>("clean") {
    delete(rootProject.layout.buildDirectory)
}