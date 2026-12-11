#!/bin/sh
# 一键安装 random-dir：从 GitHub Release 下载当前平台的二进制。
#
#   curl -fsSL https://raw.githubusercontent.com/moods445/random-dir/main/install.sh | sh
#
# 可选环境变量：
#   BIN_DIR  安装目录，默认 ~/.local/bin
#   VERSION  版本号，默认 latest（例如 VERSION=v1）
set -eu

REPO="moods445/random-dir"
VERSION="${VERSION:-latest}"
BIN_DIR="${BIN_DIR:-$HOME/.local/bin}"

case "$(uname -s)" in
  Linux) asset="random-dir-linux" ;;
  Darwin) asset="random-dir-macos" ;;
  *)
    echo "不支持的系统: $(uname -s)（Windows 请使用 install.ps1）" >&2
    exit 1
    ;;
esac

if [ "$VERSION" = "latest" ]; then
  url="https://github.com/$REPO/releases/latest/download/$asset"
else
  url="https://github.com/$REPO/releases/download/$VERSION/$asset"
fi

mkdir -p "$BIN_DIR"
curl -fsSL "$url" -o "$BIN_DIR/random-dir"
chmod +x "$BIN_DIR/random-dir"

echo "已安装: $BIN_DIR/random-dir"
case ":$PATH:" in
  *":$BIN_DIR:"*) ;;
  *) echo "提示: $BIN_DIR 不在 PATH 中，请先把它加入 PATH" ;;
esac

"$BIN_DIR/random-dir" --version
