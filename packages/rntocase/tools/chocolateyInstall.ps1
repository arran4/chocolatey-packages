$ErrorActionPreference = 'Stop'
$toolsDir = Split-Path -Parent $MyInvocation.MyCommand.Definition
$arch = [System.Runtime.InteropServices.RuntimeInformation]::OSArchitecture.ToString()
switch ($arch) {
  'X64' {
    $url = 'https://github.com/arran4/rntocase/releases/download/v0.3.5/rntocase_0.3.5_windows_amd64.zip'
    $checksum = 'a5b8358003e41c93b9cf8502f556a3a8d4947cc17766fce4948ffadba81036fd'
  }
  'Arm64' {
    $url = 'https://github.com/arran4/rntocase/releases/download/v0.3.5/rntocase_0.3.5_windows_arm64.zip'
    $checksum = '1983b35c35caed5ee071fd8f2d7da0f705bc717c90d81f035e64506652119996'
  }
  default { throw "Unsupported architecture: $arch" }
}
Install-ChocolateyZipPackage -PackageName 'rntocase' -Url $url -Checksum $checksum -ChecksumType 'sha256' -UnzipLocation $toolsDir
if (-not (Test-Path (Join-Path $toolsDir 'rntocase.exe') -PathType Leaf)) {
  throw 'Expected executable missing from downloaded archive'
}

