# Rakaat Tracker

Hands-free rakaat and sujood counter for salah, built with Flutter.

Rakaat Tracker uses your phone's sensors to count rakaat during prayer, so you can focus on salah instead of keeping count. It's live on Google Play, with **10K+ downloads** and a **4.1★ rating**.

[<img src="[https://play.google.com/intl/en_us/badges/static/images/badges/en_badge_web_generic.png](https://play.google.com/store/apps/details?id=com.fj.salah.rakaat.tracker)" alt="Get it on Google Play" height="60">](PLAY_STORE_LINK)

---

## Why

Losing count mid-prayer is common, especially for elderly people, new Muslims, and anyone with memory difficulties. Rakaat Tracker solves this without touching the phone during salah.

## Detection modes

| Mode | Sensor | How it works |
|------|--------|--------------|
| **ProxiSense** | Proximity | Place the phone where your forehead touches during sujood; each sujood is detected. |
| **PocketSense** | Accelerometer / motion | Keep the phone in your pocket; posture changes (standing, ruku, sujood) are detected. |
| **LightSense** | Ambient light | Detects light changes when you bow over the phone during sujood. |

## Features

- Automatic rakaat and sujood counting
- Three sensor-based detection modes
- Works offline
- Dark theme for low-light prayer

## Tech stack

- **Flutter** / **Dart**
- Android sensor APIs (proximity, accelerometer, light)

## Getting started

### Prerequisites

- [Flutter SDK](https://docs.flutter.dev/get-started/install)
- A physical Android device. Emulators don't provide real sensor data.

### Run locally

```bash
git clone https://github.com/YOUR_USERNAME/rakaat-tracker.git
cd rakaat-tracker
flutter pub get
flutter run
```

## Project structure

```
lib/
├── main.dart
├── ...        # screens, sensor services, widgets
```

## Roadmap

- [ ] Improve detection accuracy across more Android devices
- [ ] Extract sensor-detection logic into a reusable Flutter package
- [ ] Add unit and widget tests, plus CI
- [ ] UI overhaul with accessibility and RTL/Arabic support

## Contributing

Contributions are welcome, especially:

- Testing on different devices and reporting sensor issues
- Improving detection algorithms
- Translations

1. Fork the repo
2. Create a branch: `git checkout -b feature/your-feature`
3. Commit your changes
4. Open a pull request

For bugs, please open an issue with your **device model** and **Android version**.

## License

This project is licensed under the MIT License. See [LICENSE](LICENSE).

## syedfaisaljaved

**Faisal Javed** · [FJLabs on Google Play](https://play.google.com/store/apps/dev?id=6661394351829764948)
