import com.android.build.api.dsl.Packaging

plugins {
    id("com.android.application")
    id("kotlin-android")
    // The Flutter Gradle Plugin must be applied after the Android and Kotlin Gradle plugins.
    id("dev.flutter.flutter-gradle-plugin")
    id("com.google.gms.google-services")  // Apply the plugin here
}

android {
    namespace = "com.fj.salah.rakaat.tracker"
    compileSdk = 35
    ndkVersion = "27.0.12077973"

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_11
        targetCompatibility = JavaVersion.VERSION_11
    }

    kotlinOptions {
        jvmTarget = JavaVersion.VERSION_11.toString()
    }

    defaultConfig {
        // TODO: Specify your own unique Application ID (https://developer.android.com/studio/build/application-id.html).
        applicationId = "com.fj.salah.rakaat.tracker"
        // You can update the following values to match your application needs.
        // For more information, see: https://flutter.dev/to/review-gradle-config.
        minSdk = 24
        targetSdk = 35
        versionCode = flutter.versionCode
        versionName = flutter.versionName
    }

    signingConfigs {
        create("release") {
            storeFile = file("rakaattrackerkey.jks")  // Path to your keystore file
            storePassword = "com.fj.rakaattracker"      // Keystore password
            keyAlias = "key0"                   // Key alias
            keyPassword = "demons1996"             // Key password
        }
    }

    buildTypes {
        release {
            isMinifyEnabled = true
            isShrinkResources = true
            proguardFiles(
                getDefaultProguardFile("proguard-android-optimize.txt"),
                "proguard-rules.pro"
            )
            signingConfig = signingConfigs.getByName("release")
        }
    }

    dependencies {
        api("com.google.android.play:integrity:1.4.0")
        // IronSource and required Google Play Services
        api("com.google.android.gms:play-services-appset:16.0.2")
        api("com.google.android.gms:play-services-ads-identifier:18.0.1")
        api("com.google.android.gms:play-services-basement:18.3.0")
        // Facebook Audience Network
        api("com.facebook.android:audience-network-sdk:6.19.0")
        api("com.unity3d.ads-mediation:mediation-sdk:8.7.0")
        api("com.unity3d.ads-mediation:adquality-sdk:7.23.3")

        // Add Facebook Network
        api("com.unity3d.ads-mediation:facebook-adapter:4.3.49")
        api("com.facebook.android:audience-network-sdk:6.19.0")

    }

}

flutter {
    source = "../.."
}
