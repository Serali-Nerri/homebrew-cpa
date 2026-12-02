# CLIProxyAPI 的个人 Homebrew tap

这个仓库只维护安装配方，不托管 CPA 程序。macOS 上的 Apple Silicon 和 Intel 都直接下载 [CLIProxyAPI 官方正式版](https://github.com/router-for-me/CLIProxyAPI/releases/latest)的对应安装包，由 Homebrew 校验 SHA-256。它不是上游或 Homebrew 官方维护的 tap。

## 版本怎么跟进

[同步工作流](.github/workflows/sync-release.yml)在 GitHub 的标准 Linux runner 上按每小时的第 7、22、37、52 分钟运行。本机不轮询。GitHub 定时调度可能延迟；仓库所有者也可以在 **Actions → Sync CPA release → Run workflow** 手动检查。

[更新脚本](scripts/update_formula.rb)读取上游标记为 latest 的正式 Release。只有 Apple Silicon 和 Intel 两个包都已上传、下载地址属于该项目的对应版本、且各有有效 SHA-256，才更新[配方](Formula/cliproxyapi.rb)并由 GitHub Actions 提交到 `main`。没有新版本不提交；附件未齐则保留旧配方，下次再看；版本倒退或同版本的摘要变动会报错，留给维护者核实。校验值来自上游 GitHub Release 元数据，不是独立签名。

同步工作流只接受定时和手动触发，不处理外部 PR。只有同步任务有仓库内容写权限，使用 GitHub 自动提供的短期令牌，不需要个人访问令牌或 CPA 凭据。公开仓库长期无活动时，GitHub 可能会停用定时工作流；可以在 Actions 页面重新启用。

## 从 homebrew/core 切换（已有服务）

切换只影响 CPA，不会改变别的软件源。下面几步在你决定迁移时才需要做。先在仓库之外备份现用的配置文件，并记下配置中指定的认证目录。不要将配置、认证文件或密钥提交到 GitHub。

1. 添加 tap 并预先下载。当前 Homebrew 可以只信任这一份配方，不必信任整个 tap：

   ```sh
   pkg=serali-nerri/cpa/cliproxyapi
   brew tap serali-nerri/cpa &&
     brew trust --formula "$pkg" &&
     brew fetch "$pkg"
   ```

2. 确认下载成功，在可以短暂停机时运行：

   ```sh
   pkg=serali-nerri/cpa/cliproxyapi
   brew services stop homebrew/core/cliproxyapi &&
     brew uninstall homebrew/core/cliproxyapi &&
     brew install "$pkg" &&
     brew services start "$pkg"
   ```

   新服务显式读取原来的 `$(brew --prefix)/etc/cliproxyapi.conf`。配方只安装示例，**不写入或替换现有配置**。手动运行官方二进制时，也可以用 `cliproxyapi -config "$(brew --prefix)/etc/cliproxyapi.conf"` 指定同一文件。

3. 查看已装版本、来源及服务状态：

   ```sh
   brew list --versions "$pkg"
   jq -r '.source.tap' "$(brew --prefix "$pkg")/INSTALL_RECEIPT.json"
   brew services info "$pkg"
   ```

   来源应为 `serali-nerri/cpa`。

## 如果是首次安装

```sh
pkg=serali-nerri/cpa/cliproxyapi
brew install "$pkg"
```

示例配置在 `$(brew --prefix "$pkg")/share/cliproxyapi/config.example.yaml`。如果没有自己的配置，先复制一份（不要覆盖已有文件或符号链接）：

```sh
conf="$(brew --prefix)/etc/cliproxyapi.conf"
if [ ! -e "$conf" ] && [ ! -L "$conf" ]; then
  install -m 600 "$(brew --prefix "$pkg")/share/cliproxyapi/config.example.yaml" "$conf"
fi
```

先按[上游说明](https://help.router-for.me/cn/)设置好监听地址、访问密钥及认证，再运行 `brew services start "$pkg"`。安装本身不会启动服务。

## 后续升级或退回官方源

```sh
brew update && brew upgrade serali-nerri/cpa/cliproxyapi
```

实际升级后再运行 `brew services restart serali-nerri/cpa/cliproxyapi`。GitHub 更新配方不会自动升级或重启你的 Mac。

要退回 `homebrew/core`，备份配置后运行：

```sh
pkg=serali-nerri/cpa/cliproxyapi
brew services stop "$pkg" &&
  brew uninstall "$pkg" &&
  brew install homebrew/core/cliproxyapi &&
  brew services start homebrew/core/cliproxyapi
```

如不再使用本 tap，可以再运行 `brew untap serali-nerri/cpa`。如果 core 提供的程序版本更旧，重启前注意配置的向下兼容性。

## 验证配方

在 **Actions → Test macOS formula → Run workflow** 可以手动测试当前提交。它在 GitHub 的 Apple Silicon 和 Intel macOS runner 上分别用 Homebrew 安装和测试对应的二进制，核对安装收据，不启动代理，不访问你本机的配置或凭据。这个测试不参与每 15 分钟的轮询。
