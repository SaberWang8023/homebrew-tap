# SaberWang8023 的 Homebrew Tap

[ramdisk](https://github.com/SaberWang8023/ramdisk-for-mac) 用于管理 macOS 的 tmpfs 和 APFS 内存盘，支持 macOS 12 及以上版本的 Apple Silicon 和 Intel 机型。

## 安装

```sh
brew install saberwang8023/tap/ramdisk
ramdisk --version
```

执行 `ramdisk setup` 会安装系统服务并尝试启动内存盘。旧版用户请先按[安装说明](https://github.com/SaberWang8023/ramdisk-for-mac#安装)处理已有挂载。

```sh
ramdisk setup
ramdisk status
```

## 升级

```sh
brew update
brew upgrade saberwang8023/tap/ramdisk
ramdisk setup
```

## 卸载

**停止内存盘会丢失盘内数据，请先备份。** 已执行过 `setup` 的用户需要先停止内存盘、移除系统服务。

```sh
ramdisk stop
ramdisk uninstall
brew uninstall saberwang8023/tap/ramdisk
```

## 配方来源

[主仓库的发布流程](https://github.com/SaberWang8023/ramdisk-for-mac/actions/workflows/ci.yml)同步最新正式版的配方。两个架构的压缩包和 SHA-256 校验文件可在 [GitHub Releases](https://github.com/SaberWang8023/ramdisk-for-mac/releases/latest) 获取。
