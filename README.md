# PASTY

A clipboard manager for macOS 14 and later.

## Install

```sh
brew install --cask codeslayer-web/tap/pasty
```

PASTY is not notarized by Apple yet, so macOS blocks it the first time. Open System Settings > Privacy & Security, scroll down and click **Open Anyway**.

## Allow pasting

PASTY can only paste for you if macOS allows it. In System Settings > Privacy & Security, turn on PASTY in the list called **Accessibility**, **Device Control and Data Access** (macOS 27) or **System & App Protection Override** (macOS 27.3 and later). After an update, remove PASTY from the list and add it again.

## Update

```sh
brew upgrade --cask codeslayer-web/tap/pasty
```

## Uninstall

```sh
brew uninstall --cask pasty
```

PASTY is based on open source software released under the MIT License. The license is included in the installer.

# Convo

Dictation for Apple Silicon Macs with macOS 14 or later. Speech is turned into text on your Mac.

## Install

```sh
brew install --cask codeslayer-web/tap/convo
```

Convo is not notarized by Apple, so macOS blocks it the first time. Open System Settings > Privacy & Security, scroll down and click **Open Anyway**. Then allow Microphone and Accessibility when Convo asks.

## Update

```sh
brew upgrade --cask codeslayer-web/tap/convo
```

After an update, remove Convo from the Accessibility list and add it again.

## Uninstall

```sh
brew uninstall --cask convo
```
