$ErrorActionPreference = 'Stop'
$toolsDir = Split-Path -Parent $MyInvocation.MyCommand.Definition
$arch = [System.Runtime.InteropServices.RuntimeInformation]::OSArchitecture.ToString()
switch ($arch) {
  'X64' {
    $url = 'https://github.com/arran4/header/releases/download/v0.0.10/header_0.0.10_windows_amd64.zip'
    $checksum = '3e65f62e8711515df6e31de2df2cd46235cb5e646500c3847d2b431c551e5a40'
  }
  'Arm64' {
    $url = 'https://github.com/arran4/header/releases/download/v0.0.10/header_0.0.10_windows_arm64.zip'
    $checksum = '735e2be3d3404842d498e9cf77d693ea406b20bbc658a02b172ab728fc6104c7'
  }
  default { throw "Unsupported architecture: $arch" }
}
Install-ChocolateyZipPackage -PackageName 'header' -Url $url -Checksum $checksum -ChecksumType 'sha256' -UnzipLocation $toolsDir
if (-not (Test-Path (Join-Path $toolsDir 'header.exe') -PathType Leaf)) {
  throw 'Expected executable missing from downloaded archive'
}

