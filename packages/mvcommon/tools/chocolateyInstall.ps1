$ErrorActionPreference = 'Stop'
$toolsDir = Split-Path -Parent $MyInvocation.MyCommand.Definition
$arch = [System.Runtime.InteropServices.RuntimeInformation]::OSArchitecture.ToString()
switch ($arch) {
  'X64' {
    $url = 'https://github.com/arran4/mvcommon/releases/download/v1.0.12/mvcommon_1.0.12_windows_amd64.zip'
    $checksum = '0b0852024f0e9f21a95eee94b5a28da0224158bb82730f19bb3ad28ec0c3c0c8'
  }
  'Arm64' {
    $url = 'https://github.com/arran4/mvcommon/releases/download/v1.0.12/mvcommon_1.0.12_windows_arm64.zip'
    $checksum = '7b37197b7a0b26554192130d24a02f3a3faaa9d31c4d86ed1c9d8479669e7747'
  }
  default { throw "Unsupported architecture: $arch" }
}
Install-ChocolateyZipPackage -PackageName 'mvcommon' -Url $url -Checksum $checksum -ChecksumType 'sha256' -UnzipLocation $toolsDir
if (-not (Test-Path (Join-Path $toolsDir 'mvcommon.exe') -PathType Leaf)) {
  throw 'Expected executable missing from downloaded archive'
}

