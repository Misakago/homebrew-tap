# Misakago Homebrew Tap

[简体中文](https://github.com/Misakago/dji-vibe-mic#readme) · [English](https://github.com/Misakago/dji-vibe-mic/blob/main/README.en.md) · [日本語](https://github.com/Misakago/dji-vibe-mic/blob/main/README.ja.md) · [한국어](https://github.com/Misakago/dji-vibe-mic/blob/main/README.ko.md)

[**dji-vibe-mic**](https://github.com/Misakago/dji-vibe-mic) 将一代 DJI Mic Mini 的配对键映射到 macOS 上的听写、发送和撤销快捷键。独立第三方项目，与 DJI、OpenAI 或 Apple 无隶属或背书关系。

## 安装

```sh
brew install --cask misakago/tap/dji-vibe-mic
```

需要 Apple Silicon、macOS 26 或更新版本、当前 Homebrew 和相应的 Xcode Command Line Tools。Cask 校验 GitHub 标签源码的 SHA256，在本机编译、签名并安装菜单栏应用与独立虚拟输入。未进行 Apple 公证。系统音频目录写入需要管理员授权。安装程序不会重启音频服务。

在 Finder 中搜索 `dji-vibe-mic`。只在听写客户端中选择「听写麦克风」，保持系统默认设备不变。若提示待加载，请在方便时重启 Mac。首代发射器和接收器尚待实机验证。[首次使用与权限](https://github.com/Misakago/dji-vibe-mic#setup) · [验证范围](https://github.com/Misakago/dji-vibe-mic/blob/main/Docs/Verification.md)

## 更新与卸载

在「设备 → 软件更新」中确认安装，或使用以下命令。

```sh
brew upgrade --cask dji-vibe-mic
```

先结束听写，再卸载应用与音频组件。

```sh
brew uninstall --cask dji-vibe-mic
```

默认保留偏好。要同时清除配置，在卸载命令中附加 `--zap`。最后一个 Cask 卸载后，可按需执行 `brew untap misakago/tap`。

## 维护

配方由[主仓库的发布脚本](https://github.com/Misakago/dji-vibe-mic/blob/main/Scripts/release.sh)根据固定的源码归档生成，两个仓库使用相同的版本标签。配方和项目原创代码使用 [MIT](LICENSE) 许可。
