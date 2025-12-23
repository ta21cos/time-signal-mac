# Time Signal

macOS メニューバー常駐の時報アプリ

![macOS](https://img.shields.io/badge/macOS-13.0+-blue)
![Swift](https://img.shields.io/badge/Swift-5.9-orange)
![License](https://img.shields.io/badge/license-MIT-green)

## Features

- ⏰ 定期的な時報通知（1時間 / 30分 / 15分 間隔）
- 🔔 macOS ネイティブ通知
- ✨ オーバーレイアニメーション（Confetti / Clock / Pulse）
- 🎛️ メニューバーから簡単設定

## Screenshots

メニューバーに常駐し、設定した間隔で時刻を通知します。

## Requirements

- macOS 13.0 (Ventura) 以降
- Xcode 15.0 以降

## Installation

### ビルド方法

1. **xcodegen のインストール**（初回のみ）

```bash
brew install xcodegen
```

2. **プロジェクト生成**

```bash
cd TimeSignal
xcodegen generate
```

3. **Xcode でビルド**

```bash
open TimeSignal.xcodeproj
```

Xcode で `Cmd + R` でビルド＆実行。

### リリースビルド

```bash
xcodebuild -project TimeSignal.xcodeproj -scheme TimeSignal -configuration Release build
```

ビルドされた `Time Signal.app` を `/Applications` にコピーしてインストール。

## Usage

1. アプリを起動すると、メニューバーに 🔔 アイコンが表示されます
2. アイコンをクリックして設定パネルを開きます
3. 設定項目：
   - **Enable/Disable**: 時報の有効/無効
   - **Interval**: 通知間隔（15分 / 30分 / 1時間）
   - **Notification Type**: 通知方法（ネイティブ / オーバーレイ / 両方）
   - **Overlay Style**: オーバーレイのスタイル（Confetti / Clock / Pulse）
4. 「Test Notification」ボタンで通知をテストできます

## Development

### プロジェクト構成

```
TimeSignal/
├── Sources/TimeSignal/
│   ├── TimeSignalApp.swift      # エントリポイント
│   ├── Models/
│   │   └── Preferences.swift    # 設定モデル
│   ├── Managers/
│   │   ├── TimerManager.swift   # タイマー管理
│   │   ├── NotificationManager.swift # 通知管理
│   │   └── OverlayManager.swift # オーバーレイ管理
│   └── Views/
│       ├── MenuBarView.swift    # メニューバーUI
│       ├── SettingsView.swift   # 設定画面
│       └── OverlayView.swift    # オーバーレイアニメーション
├── Resources/
│   ├── Info.plist
│   └── TimeSignal.entitlements
└── project.yml                  # xcodegen 設定
```

### ログイン時に自動起動

「システム環境設定」→「一般」→「ログイン項目」で `Time Signal.app` を追加してください。

## License

MIT License
