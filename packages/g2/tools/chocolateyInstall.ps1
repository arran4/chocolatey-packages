$ErrorActionPreference = 'Stop'
$toolsDir = Split-Path -Parent $MyInvocation.MyCommand.Definition
$arch = [System.Runtime.InteropServices.RuntimeInformation]::OSArchitecture.ToString()
switch ($arch) {
  'X64' {
    $url = 'https://github.com/arran4/g2/releases/download/v0.0.114/g2_0.0.114_windows_amd64.zip'
    $checksum = '8d7409786af8e979caf37b5dbcaee94cafff18dd947fef17ff957192c7157ca2'
  }
  'Arm64' {
    $url = 'https://github.com/arran4/g2/releases/download/v0.0.114/g2_0.0.114_windows_arm64.zip'
    $checksum = 'd5353ba70325179758f8b33ead36c240f0a5829511d81a876a8695f3d11cedfc'
  }
  default { throw "Unsupported architecture: $arch" }
}
Install-ChocolateyZipPackage -PackageName 'g2' -Url $url -Checksum $checksum -ChecksumType 'sha256' -UnzipLocation $toolsDir
if (-not (Test-Path (Join-Path $toolsDir 'g2.exe') -PathType Leaf)) {
  throw 'Expected executable missing from downloaded archive'
}

