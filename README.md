# CLIProxyAPI 的 Homebrew tap

这个 tap 为 Apple Silicon 和 Intel Mac 提供 CLIProxyAPI（CPA）的安装配方，跟随 [CLIProxyAPI 的上游正式版](https://github.com/router-for-me/CLIProxyAPI/releases/latest)更新。安装或升级时，Homebrew 直接从上游下载对应架构的安装包，并校验 SHA-256。

本 tap 由 Serali-Nerri 个人维护，不属于 CLIProxyAPI 或 Homebrew 官方项目，也不托管安装包。

## 首次安装

如果 CPA 已作为 homebrew/core 服务运行，请使用下一节的迁移步骤。

```sh
pkg=serali-nerri/cpa/cliproxyapi
brew install "$pkg"
```

安装不会启动服务。示例配置位于 `$(brew --prefix "$pkg")/share/cliproxyapi/config.example.yaml`。以下命令将示例复制为服务配置，权限设为仅当前用户可读写；如果目标路径已有文件或符号链接，则保留原样：

```sh
conf="$(brew --prefix)/etc/cliproxyapi.conf"
if [ ! -e "$conf" ] && [ ! -L "$conf" ]; then
  install -m 600 "$(brew --prefix "$pkg")/share/cliproxyapi/config.example.yaml" "$conf"
fi
```

按[上游文档](https://help.router-for.me/cn/)设置监听地址、访问密钥和认证方式后，运行 `brew services start "$pkg"` 启动服务。

## 从 homebrew/core 迁移已有服务

迁移只更换 CPA 的配方来源，其他软件包仍使用原来的源。迁移前，将当前配置文件备份到仓库以外的位置，并记下配置中指定的认证目录。不要将配置、认证文件或密钥提交到 GitHub。

1. 添加 tap，只信任 CPA 这一份配方，并在原服务仍运行时下载安装包：

   ```sh
   pkg=serali-nerri/cpa/cliproxyapi
   brew tap serali-nerri/cpa &&
     brew trust --formula "$pkg" &&
     brew fetch "$pkg"
   ```

2. 确认下载成功后，选择可短暂停机的时段切换：

   ```sh
   pkg=serali-nerri/cpa/cliproxyapi
   brew services stop homebrew/core/cliproxyapi &&
     brew uninstall homebrew/core/cliproxyapi &&
     brew install "$pkg" &&
     brew services start "$pkg"
   ```

   新服务沿用 `$(brew --prefix)/etc/cliproxyapi.conf`。配方只安装示例，不写入或替换现有配置。手动运行 CPA 时，可用 `cliproxyapi -config "$(brew --prefix)/etc/cliproxyapi.conf"` 指定同一文件。

3. 查看已安装的版本和服务状态，并核对安装收据中的来源是否为 `serali-nerri/cpa`：

   ```sh
   brew list --versions "$pkg"
   jq -r '.source.tap' "$(brew --prefix "$pkg")/INSTALL_RECEIPT.json"
   brew services info "$pkg"
   ```

## 升级

GitHub 上的配方更新不会自动升级本机的 CPA，也不会重启服务。要安装新版，先刷新 Homebrew 配方，再升级 CPA：

```sh
brew update && brew upgrade serali-nerri/cpa/cliproxyapi
```

如果 CPA 作为 Homebrew 服务运行，实际升级后用 `brew services restart serali-nerri/cpa/cliproxyapi` 重启服务。

## 切回 homebrew/core

切回 `homebrew/core` 前先备份配置。如果官方配方提供的 CPA 版本较旧，先确认旧版能读取当前配置，因为下面的命令会在安装后启动服务：

```sh
pkg=serali-nerri/cpa/cliproxyapi
brew services stop "$pkg" &&
  brew uninstall "$pkg" &&
  brew install homebrew/core/cliproxyapi &&
  brew services start homebrew/core/cliproxyapi
```

不再使用此 tap 时，可运行 `brew untap serali-nerri/cpa` 将其移除。

## 配方同步

[同步工作流](.github/workflows/sync-release.yml)在 GitHub 的标准 Linux runner 上运行，计划在每小时的第 7、22、37、52 分钟检查上游版本。GitHub 有时会延迟执行。安装本 tap 不会在 Mac 上添加定时任务。

[更新脚本](scripts/update_formula.rb)读取上游标记为 latest 的正式版。Apple Silicon 和 Intel 两个安装包都上传后，脚本逐一检查下载地址是否指向上游的对应版本，以及 SHA-256 的格式是否正确。新版通过检查后，GitHub Actions 将更新后的[配方](Formula/cliproxyapi.rb)提交到 `main`。校验值取自上游 GitHub Release 的元数据，不是独立签名。

版本和校验值未变时，不产生提交。安装包或校验值尚不齐全时，脚本保留原配方，等下一次检查。如果上游版本号回退，或同一版本的校验值发生变化，脚本会报错并保留原配方，需由维护者核实。

同步只接受定时或手动触发，外部 PR 不会触发它。在本仓库的工作流中，只有同步任务有权写入仓库内容。它使用 GitHub 签发的短期令牌，不需要个人访问令牌或 CPA 凭据。

维护者可在 Actions 页面选择 **Sync CPA release**，点击 **Run workflow** 手动检查。公开仓库长期没有活动时，GitHub 可能会停用定时任务，可在同一页面重新启用。

## 安装测试

维护者可在 Actions 页面选择 **Test macOS formula**，点击 **Run workflow** 测试所选提交的配方。此测试只接受手动触发，不随每 15 分钟的版本检查运行。

工作流分别在 GitHub 托管的 Apple Silicon 和 Intel Mac 上用 Homebrew 安装 CPA，测试对应的二进制程序，并核对安装收据中的来源。测试不启动代理，也不读取用户本机的配置或凭据。
