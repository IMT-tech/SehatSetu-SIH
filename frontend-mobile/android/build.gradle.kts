// allprojects {
//     repositories {
//         google()
//         mavenCentral()
//     }
// }

// val newBuildDir: Directory =
//     rootProject.layout.buildDirectory
//         .dir("../../build")
//         .get()
// rootProject.layout.buildDirectory.value(newBuildDir)

// subprojects {
//     val newSubprojectBuildDir: Directory = newBuildDir.dir(project.name)
//     project.layout.buildDirectory.value(newSubprojectBuildDir)
// }
// subprojects {
//     project.evaluationDependsOn(":app")
// }

// tasks.register<Delete>("clean") {
//     delete(rootProject.layout.buildDirectory)
// }

// subprojects {
//     afterEvaluate { project ->
//         if (project.hasProperty("android")) {
//             project.android {
//                 // Forcing all external plugins (like WebRTC) to match SDK 36
//                 compileSdk = 36
//                 defaultConfig {
//                     targetSdk = 36
//                 }
//             }
//         }
//     }
// }
// allprojects {
//     repositories {
//         google()
//         mavenCentral()
//     }
// }

// val rootProjectBuildDir = project.layout.buildDirectory.dir("../../build").get().asFile
// subprojects {
//     project.layout.buildDirectory.set(rootProjectBuildDir.resolve(project.name))
// }
// subprojects {
//     plugins.withType<com.android.build.gradle.api.AndroidBasePlugin> {
//         configure<com.android.build.gradle.BaseExtension> {
//             compileSdkVersion(36)
//             defaultConfig {
//                 targetSdkVersion(36)
//             }
//         }
//     }
// }

// tasks.register<Delete>("clean") {
//     delete(rootProject.layout.buildDirectory)
// }

allprojects {
    repositories {
        google()
        mavenCentral()
    }
}

val rootProjectBuildDir = project.layout.buildDirectory.dir("../../build").get().asFile
subprojects {
    project.layout.buildDirectory.set(rootProjectBuildDir.resolve(project.name))
}

// 💡 THE FIX: This loop forces every plugin (including flutter_webrtc) to compile with SDK 36
subprojects {
    afterEvaluate {
        if (plugins.hasPlugin("com.android.application") || plugins.hasPlugin("com.android.library")) {
            extensions.findByType<com.android.build.gradle.BaseExtension>()?.apply {
                compileSdkVersion(36)
                defaultConfig {
                    targetSdkVersion(36)
                }
            }
        }
    }
}

tasks.register<Delete>("clean") {
    delete(rootProject.layout.buildDirectory)
}
