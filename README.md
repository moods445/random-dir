# random-dir

在当前目录创建一个以当前时间命名的文件夹，格式为 `rd-yyyyMMdd-HHmmss`，例如 `rd-20261211-143216`。

## 一键安装

macOS / Linux：

```sh
curl -fsSL https://raw.githubusercontent.com/moods445/random-dir/main/install.sh | sh
```

Windows（PowerShell）：

```powershell
irm https://raw.githubusercontent.com/moods445/random-dir/main/install.ps1 | iex
```

脚本会从 [GitHub Release](https://github.com/moods445/random-dir/releases/latest) 下载当前平台的二进制，安装到 `~/.local/bin`（Windows 为 `%USERPROFILE%\.local\bin`）。

可选环境变量：

| 变量 | 作用 | 默认值 |
| --- | --- | --- |
| `BIN_DIR` | 安装目录 | `~/.local/bin` |
| `VERSION` | 指定版本号 | `latest` |

```sh
BIN_DIR=/usr/local/bin VERSION=v1.02 curl -fsSL https://raw.githubusercontent.com/moods445/random-dir/main/install.sh | sh
```

## 使用

```sh
random-dir            # 在当前目录创建 rd-20261211-143216
random-dir --version  # 打印 random-dir v1.02
```

## 手动下载

从 [Releases](https://github.com/moods445/random-dir/releases/latest) 下载对应平台的文件，放到 PATH 中的任意目录并赋予可执行权限：

| 平台 | 文件 |
| --- | --- |
| Linux x86_64 | `random-dir-linux` |
| macOS（Intel + Apple Silicon 通用） | `random-dir-macos` |
| Windows x86_64 | `random-dir-windows.exe` |

## 从源码编译

零依赖，只用标准库：

```sh
rustc -O main.rs -o random-dir
```

每次推送 `v*` 标签时，GitHub Actions 会在 Linux、macOS、Windows 上编译并运行验证，然后把三个平台的可执行文件发布到对应的 Release。
