$ErrorActionPreference = 'Stop'
$toolsDir = Split-Path -Parent $MyInvocation.MyCommand.Definition
$arch = [System.Runtime.InteropServices.RuntimeInformation]::OSArchitecture.ToString()
switch ($arch) {
  'X64' {
    $url = 'https://github.com/arran4/directoryGrouperBySize/releases/download/v1.0.4/directoryGrouperBySize_1.0.4_windows_amd64.zip'
    $checksum = '9551acaa8f515b3195e725aa1fe0d404d278ab4c7b9ceb4d9b9961c6ba8f73e7'
  }
  'Arm64' {
    $url = 'https://github.com/arran4/directoryGrouperBySize/releases/download/v1.0.4/directoryGrouperBySize_1.0.4_windows_arm64.zip'
    $checksum = '1645a4cd301fb44db7de58a7487ade2ca8e6e9982e7625156394a35b22a86a38'
  }
  default { throw "Unsupported architecture: $arch" }
}
Install-ChocolateyZipPackage -PackageName 'directorygrouperbysize' -Url $url -Checksum $checksum -ChecksumType 'sha256' -UnzipLocation $toolsDir
if (-not (Test-Path (Join-Path $toolsDir 'directoryGrouperBySize.exe') -PathType Leaf)) {
  throw 'Expected executable missing from downloaded archive'
}

