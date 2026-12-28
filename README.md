# PocketLake Homebrew Tap

Official Homebrew Tap for [PocketLake](https://github.com/pocketlake) native macOS apps.

**English** · [简体中文](#简体中文)

---

## Install

```bash
# Install Cue
brew install --cask pocketlake/tap/cue

# Install Tuck
brew install --cask pocketlake/tap/tuck
```

Or add the tap once and install by short name:

```bash
brew tap pocketlake/tap
brew install --cask cue tuck
```

> **Note:** Both casks clear `com.apple.quarantine` in `postflight`, so `Cue.app` and `Tuck.app` launch directly without Gatekeeper warnings.

## Upgrade & Uninstall

```bash
# Upgrade
brew upgrade --cask pocketlake/tap/cue
brew upgrade --cask pocketlake/tap/tuck

# Uninstall (keep config)
brew uninstall --cask pocketlake/tap/cue
brew uninstall --cask pocketlake/tap/tuck

# Uninstall completely (remove config & caches)
brew uninstall --cask --zap pocketlake/tap/cue
brew uninstall --cask --zap pocketlake/tap/tuck
```

## Available Casks

| Cask | Repository | Requirements | Summary |
| --- | --- | --- | --- |
| `cue` | [pocketlake/cue](https://github.com/pocketlake/cue) | macOS 14+ (Apple Silicon) | On-device `Fn` voice-intent engine & zero-parallax optical cursor magnifier |
| `tuck` | [pocketlake/tuck](https://github.com/pocketlake/tuck) | macOS 13+ (Apple Silicon) | Minimalist menu bar manager, screenshot & pin, keep-awake, and mouse toolbox |

## Maintainer Sync

After publishing a new GitHub Release, update version and SHA-256 in one step:

```bash
./scripts/update-cask.sh cue <version>
./scripts/update-cask.sh tuck <version>
```

---

## 简体中文

[PocketLake](https://github.com/pocketlake) 原生 macOS 应用官方 Homebrew Tap。

### 一行安装

```bash
# 安装 Cue
brew install --cask pocketlake/tap/cue

# 安装 Tuck
brew install --cask pocketlake/tap/tuck
```

也可以先添加 Tap，再用短名称安装：

```bash
brew tap pocketlake/tap
brew install --cask cue tuck
```

> **说明：** 两个 Cask 均在 `postflight` 阶段自动移除 `com.apple.quarantine` 隔离属性，安装完成后可直接打开，无需手动绕过 Gatekeeper 弹窗。

### 升级与卸载

```bash
# 升级到最新版本
brew upgrade --cask pocketlake/tap/cue
brew upgrade --cask pocketlake/tap/tuck

# 卸载应用（保留配置）
brew uninstall --cask pocketlake/tap/cue
brew uninstall --cask pocketlake/tap/tuck

# 彻底卸载（同时清理配置与缓存）
brew uninstall --cask --zap pocketlake/tap/cue
brew uninstall --cask --zap pocketlake/tap/tuck
```

### 收录应用

| Cask | 仓库 | 系统要求 | 简介 |
| --- | --- | --- | --- |
| `cue` | [pocketlake/cue](https://github.com/pocketlake/cue) | macOS 14+ (Apple Silicon) | 端侧 `Fn` 语音意图引擎 + 零视差光学光标放大镜 |
| `tuck` | [pocketlake/tuck](https://github.com/pocketlake/tuck) | macOS 13+ (Apple Silicon) | 极简原生菜单栏整理、截图贴图、防休眠与鼠标工具箱 |

### 维护者发版同步

新版本在 GitHub Release 发布后，可一键拉取 DMG、校验 SHA-256 并更新对应 Cask：

```bash
./scripts/update-cask.sh cue <version>
./scripts/update-cask.sh tuck <version>
```
