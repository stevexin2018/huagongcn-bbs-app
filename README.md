# 化工机械研究社区跨平台客户端 (Huagongcn BBS App)

[![Build and Release Multi-Platform Apps](https://github.com/stevexin2018/huagongcn-bbs-app/actions/workflows/build.yml/badge.svg)](https://github.com/stevexin2018/huagongcn-bbs-app/actions/workflows/build.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)
[![Flutter](https://img.shields.io/badge/Flutter-3.19.6-02569B?logo=flutter)](https://flutter.dev)

**v0.3.0 本地新版**使用新论坛域名；Android 新版使用独立包名 com.huagongjxcn.bbs，可与旧版并存；首次升级请重新登录。讨论列表支持分页追加、重试和按帖子 ID 去重。下方既有 GitHub 下载链接指向历史版本，不包含本次迁移。

面向化工装备、压力容器工程实战与 ASME BPVC 规范研读社区（[https://bbs.huagongjxcn.com](https://bbs.huagongjxcn.com)）的现代全平台原生客户端。

---

## 📱 支持平台与历史构建下载 (v0.2.1-beta)

所有客户端均由 GitHub Actions 在云端环境自动原生编译构建，支持全平台原生运行与三栏响应式自适应布局：

| 平台类别 | 操作系统与架构 | 安装包下载 | 运行说明 |
| :--- | :--- | :--- | :--- |
| **Android** | Android 5.0+ (Universal ARM/x86) | [📥 huagongcn-bbs-v0.2.1-beta-android.apk (21.0 MB)](https://github.com/stevexin2018/huagongcn-bbs-app/releases/download/v0.2.1-beta/huagongcn-bbs-v0.2.1-beta-android.apk) | 支持各类安卓手机与工控平板 |
| **Windows** | Windows 10 / 11 (x64) | [📥 huagongcn-bbs-v0.2.1-beta-windows-x64.zip (11.5 MB)](https://github.com/stevexin2018/huagongcn-bbs-app/releases/download/v0.2.1-beta/huagongcn-bbs-v0.2.1-beta-windows-x64.zip) | 解压即用绿色版，双击 exe 直接运行 |
| **macOS** | macOS 11.0+ (Apple Silicon M系列 / Intel) | [📥 huagongcn-bbs-v0.2.1-beta-macos-universal.zip (19.9 MB)](https://github.com/stevexin2018/huagongcn-bbs-app/releases/download/v0.2.1-beta/huagongcn-bbs-v0.2.1-beta-macos-universal.zip) | 解压拖入 Applications 目录即可 |
| **Linux** | Ubuntu / Debian / CentOS / Arch (x64) | [📥 huagongcn-bbs-v0.2.1-beta-linux-x64.tar.gz (9.4 MB)](https://github.com/stevexin2018/huagongcn-bbs-app/releases/download/v0.2.1-beta/huagongcn-bbs-v0.2.1-beta-linux-x64.tar.gz) | 解压后直接运行可执行二进制文件 |

---

## 🌟 核心特性与技术栈

1. **社区官方 API 实时驱动**：
   - 直连官方论坛后端（`https://bbs.huagongjxcn.com/api`）；
   - 支持主题列表分页拉取、版块分类过滤、主题楼层互动及用户认证。
2. **工科专业级排版支持**：
   - 深度集成 **Markdown 渲染引擎**；
   - 完美适配压力容器工程公式、参数对比表格、规范引用卡片。
3. **自适应响应式架构（Responsive UI）**：
   - 屏幕宽度 `< 900px`（移动端）：自适应单栏沉浸式信息流与抽屉导航；
   - 屏幕宽度 `≥ 900px`（桌面端）：自适应三栏专业工作台（左侧分类树 + 中间讨论流 + 顶部快捷检索）。

---

## 🛠️ 本地开发与构建

```bash
git clone https://github.com/stevexin2018/huagongcn-bbs-app.git
cd huagongcn-bbs-app
flutter pub get

# 运行调试
flutter run

# 全平台编译
flutter create --project-name=huagongcn_bbs_app --platforms=android .
python scripts/configure_android.py
flutter build apk --release
flutter build windows --release
flutter build macos --release
flutter build linux --release
```

---

## 📄 开源协议
本项目基于 **MIT License** 开源。
欢迎广大会工机械、化工装备设计与压力容器工程技术同仁参与共建！

Android 分发前按 `scripts/android-signing-sha256.txt` 核对签名。请在自己的安全备份中保管签名密钥，勿放入仓库；不同证书的构建不能作为同包名升级发布。
