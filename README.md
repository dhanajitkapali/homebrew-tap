# dhanajitkapali/homebrew-tap

Homebrew tap for:

- [Markmer](https://dhanajitkapali.github.io/Markmer/), a native macOS Markdown reader with inline Mermaid diagrams.
- [Nock](#nock), a to-do list and widgets in the menu bar and notch.
- [Ferry](#ferry), photo and file sharing between your Mac, phones and TV over Wi‑Fi.

## Install

```bash
brew install --cask dhanajitkapali/tap/markmer
```

Markmer is open source but not notarized, so macOS blocks its first launch: open it once, then click **Open Anyway** in System Settings › Privacy & Security.

## Update

```bash
brew upgrade --cask markmer
```

The cask is bumped automatically by the [Markmer release workflow](https://github.com/dhanajitkapali/Markmer/blob/main/.github/workflows/release.yml) whenever a new version is tagged.

## Nock

A to-do list that lives in the menu bar and the notch, with widgets for music, calendar, meetings, a prompter, a focus timer and more. Needs macOS 26 or later.

```bash
brew install --cask dhanajitkapali/tap/nock
```

Nock is not notarized, so macOS blocks its first launch: open it once, then click **Open Anyway** in System Settings › Privacy & Security. It is ad-hoc signed, so after each upgrade macOS asks again for the permissions you gave it.

```bash
brew upgrade --cask nock
```

Releases are attached to this repository, tagged `nock-v<version>`.

## Ferry

Share photos and files between your Mac, iPhone, Android phones and Android TV over Wi‑Fi: no cloud, no account. Cast a photo or video to another device, and keep a pool folder in sync on all of them. Needs macOS 14 or later.

```bash
brew install --cask dhanajitkapali/tap/ferry
```

Ferry is not notarized, so macOS blocks its first launch: open it once, then click **Open Anyway** in System Settings › Privacy & Security. It is ad-hoc signed, so after each upgrade macOS asks again for Photos and Local Network access.

```bash
brew upgrade --cask ferry
```

**Android (phone and TV):** Homebrew can't install Android apps. Download `Ferry-<version>.apk` from the [latest `ferry-android-v` release](https://github.com/dhanajitkapali/homebrew-tap/releases?q=ferry-android&expanded=true) on the device and open it (allow installing from your browser or file manager when Android asks). Android 9 or later.

Releases are attached to this repository, tagged `ferry-v<version>` (Mac) and `ferry-android-v<version>` (Android).
