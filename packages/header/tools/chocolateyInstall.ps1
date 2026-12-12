$ErrorActionPreference = 'Stop'
$toolsDir = Split-Path -Parent $MyInvocation.MyCommand.Definition
$arch = [System.Runtime.InteropServices.RuntimeInformation]::OSArchitecture.ToString()
switch ($arch) {
  'X64' {
    $url = 'https://github.com/arran4/header/releases/download/v0.0.7/header_0.0.7_windows_amd64.zip'
    $checksum = '26ae8c437c0ba8b5a4217b9ac6e208abb5ec2b5e71244ca6bdb4d205ac771599'
  }
  'Arm64' {
    $url = 'https://github.com/arran4/header/releases/download/v0.0.7/header_0.0.7_windows_arm64.zip'
    $checksum = '43dcdb1f2a7d9d7130c83905c85b6540b387b0792859ff4d12d948f21f4dde72'
  }
  default { throw "Unsupported architecture: $arch" }
}
Install-ChocolateyZipPackage -PackageName 'header' -Url $url -Checksum $checksum -ChecksumType 'sha256' -UnzipLocation $toolsDir
if (-not (Test-Path (Join-Path $toolsDir 'header.exe') -PathType Leaf)) {
  throw 'Expected executable missing from downloaded archive'
}

