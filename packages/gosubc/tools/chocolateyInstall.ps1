$ErrorActionPreference = 'Stop'
$toolsDir = Split-Path -Parent $MyInvocation.MyCommand.Definition
$arch = [System.Runtime.InteropServices.RuntimeInformation]::OSArchitecture.ToString()
switch ($arch) {
  'X64' {
    $url = 'https://github.com/arran4/go-subcommand/releases/download/v0.0.38/gosubc_0.0.38_windows_amd64.zip'
    $checksum = '990ff89209b9daa9ffdf5780911a5de382e263e20083f16c05daca95862d4362'
  }
  'Arm64' {
    $url = 'https://github.com/arran4/go-subcommand/releases/download/v0.0.38/gosubc_0.0.38_windows_arm64.zip'
    $checksum = '771ccbcd0efd6c0c74bc30770041142353cc495c49af266d952d80200bb9bfa2'
  }
  default { throw "Unsupported architecture: $arch" }
}
Install-ChocolateyZipPackage -PackageName 'gosubc' -Url $url -Checksum $checksum -ChecksumType 'sha256' -UnzipLocation $toolsDir
if (-not (Test-Path (Join-Path $toolsDir 'gosubc.exe') -PathType Leaf)) {
  throw 'Expected executable missing from downloaded archive'
}

