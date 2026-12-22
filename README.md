# Salah

A macOS menu bar app that shows the next prayer, its time and the time left, with a hadith on the virtue of prayer.

<img src="docs/menubar.png" alt="Salah menu bar label" height="30">

<img src="docs/screenshot.png" alt="Salah popover" width="320">

## Features

- Next prayer, its time and the time left in the menu bar
- Daily prayer times with the next prayer highlighted
- A hadith with its source, matched to the upcoming prayer, with a shuffle button
- A notification at every prayer time
- Automatic location, or a manual city and country
- Calculation methods: Egyptian General Authority, Umm al-Qura, Muslim World League, ISNA, Karachi, Diyanet
- English and Arabic (RTL layout, Arabic-Indic digits, Arabic hadith text); defaults to your system language
- Launch at login

## Requirements

- macOS 15 or later
- Xcode or the Swift 5.9+ toolchain

## Install

```sh
git clone https://github.com/FathyMuhamed/salah.git
cd salah
./build.sh
```

`build.sh` builds the app, installs it to `~/Applications/Salah.app`, and launches it. Allow notifications when macOS asks.

## Use

- Click the menu bar item to see all prayer times and the hadith.
- Click the gear icon to set language, location, calculation method, notifications and launch at login.
- Quit from the popover.

Test a notification:

```sh
~/Applications/Salah.app/Contents/MacOS/Salah --test-notification
```

## Data

- Prayer times: [Aladhan API](https://aladhan.com/prayer-times-api)
- Location: IP lookup through [ipwho.is](https://ipwho.is), only when "Detect location" is on

## Customize

- Hadiths (English and Arabic): `Sources/Salah/Models/Virtue.swift`
- UI strings: `Sources/Salah/Models/Language.swift`
- Icon: edit `Tools/make-icon.swift`, then regenerate `Resources/AppIcon.icns`

Hadith wording was checked against the Arabic and English texts of the [hadith-api](https://github.com/fawazahmed0/hadith-api) dataset. Gradings differ between scholars for some narrations (for example Nasa'i 465).

## License

MIT
