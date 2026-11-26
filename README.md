# 小六壬 · iOS 云端构建仓

农历月·日·时三宫同参的六神断事工具。本仓库为 iOS 原生壳：SwiftUI 入口 + WKWebView 承载本地网页资源，由 GitHub Actions 在云端 macOS 上编译出未签名 IPA。

## 目录

```
xiaoliuren-ios/
├─ project.yml                       # XcodeGen 工程定义
├─ Info.plist                        # 显示名「小六壬」、竖屏、深色启动
├─ Xiaoliuren/
│   ├─ XiaoliurenApp.swift           # App 入口
│   ├─ WebView.swift                 # WKWebView 本地加载壳
│   └─ www/                          # 打进 App 束的网页副本
│       ├─ index.html
│       ├─ manifest.webmanifest
│       ├─ sw.js
│       └─ icons/
├─ .github/workflows/ios-build.yml   # 云端编译未签名 IPA
└─ README.md
```

## 云端出包

推送 main 分支后，Actions 自动运行；也可在仓库 Actions 页手动触发 `iOS Build (unsigned IPA)`。产物为 `Xiaoliuren-unsigned.ipa`，在运行记录的 Artifacts 中下载，保留 90 天。

构建参数：bundle id `com.tianqi.Xiaoliuren`，最低系统 iOS 15.0，arm64，Release，不签名。

## 装到 iPhone

未签名 IPA 不能直接安装，需用 Sideloadly（或 AltStore）以本人 Apple ID 签名侧载：

1. 数据线连接 iPhone 并信任电脑。
2. Sideloadly 选择下载的 IPA，填入本人 Apple ID 与密码（必要时填双重认证验证码）。
3. 手机「设置 → 通用 → VPN 与设备管理」中信任该开发者。

免费账号签名 7 天有效，到期需重新签名安装；长期分发走 TestFlight 或 App Store。

## 说明

- 网页内的「添加到主屏幕」引导提示在原生壳内由脚本自动移除。
- 手札记录仅存本机，不联网、不上传。
- 断辞仅供民俗参详，不作医疗、法律、投资等专业决策依据。
- 产物署名：汉基科技。
