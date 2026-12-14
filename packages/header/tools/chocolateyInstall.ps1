$ErrorActionPreference = 'Stop'
$toolsDir = Split-Path -Parent $MyInvocation.MyCommand.Definition
$arch = [System.Runtime.InteropServices.RuntimeInformation]::OSArchitecture.ToString()
switch ($arch) {
  'X64' {
    $url = 'https://github.com/arran4/header/releases/download/v0.0.9/header_0.0.9_windows_amd64.zip'
    $checksum = 'd75baa84b556d1ce9f4bacf34b6cdd8fa6846d3b0cb04ac22c7ff6b5204e808d'
  }
  'Arm64' {
    $url = 'https://github.com/arran4/header/releases/download/v0.0.9/header_0.0.9_windows_arm64.zip'
    $checksum = '9bda38c915229346ff08a757f6ff249714d9d75a70a8a3e7ba6fefcc48141f9c'
  }
  default { throw "Unsupported architecture: $arch" }
}
Install-ChocolateyZipPackage -PackageName 'header' -Url $url -Checksum $checksum -ChecksumType 'sha256' -UnzipLocation $toolsDir
if (-not (Test-Path (Join-Path $toolsDir 'header.exe') -PathType Leaf)) {
  throw 'Expected executable missing from downloaded archive'
}

