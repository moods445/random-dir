# 一键安装 random-dir：从 GitHub Release 下载 Windows 版。
#
#   irm https://raw.githubusercontent.com/moods445/random-dir/main/install.ps1 | iex
#
# 可选环境变量：
#   BIN_DIR  安装目录，默认 %USERPROFILE%\.local\bin
#   VERSION  版本号，默认 latest（例如 $env:VERSION = 'v1'）
$ErrorActionPreference = 'Stop'

$repo = 'moods445/random-dir'
$version = if ($env:VERSION) { $env:VERSION } else { 'latest' }
$binDir = if ($env:BIN_DIR) { $env:BIN_DIR } else { Join-Path $HOME '.local\bin' }

if ($version -eq 'latest') {
    $url = "https://github.com/$repo/releases/latest/download/random-dir-windows.exe"
} else {
    $url = "https://github.com/$repo/releases/download/$version/random-dir-windows.exe"
}

New-Item -ItemType Directory -Force -Path $binDir | Out-Null
$dest = Join-Path $binDir 'random-dir.exe'
Invoke-WebRequest -Uri $url -OutFile $dest

Write-Host "已安装: $dest"
if ($env:Path -notlike "*$binDir*") {
    Write-Host "提示: $binDir 不在 PATH 中，可执行:"
    Write-Host "[Environment]::SetEnvironmentVariable('Path', `$env:Path;$binDir, 'User')"
}

& $dest --version
