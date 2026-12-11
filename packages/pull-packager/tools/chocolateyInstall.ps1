$ErrorActionPreference = 'Stop'
$toolsDir = Split-Path -Parent $MyInvocation.MyCommand.Definition
$arch = [System.Runtime.InteropServices.RuntimeInformation]::OSArchitecture.ToString()
switch ($arch) {
  'X64' {
    $url = 'https://github.com/arran4/pull-packager/releases/download/v0.0.14/pull-packager_0.0.14_windows_amd64.zip'
    $checksum = 'ea986f1baeff5030f0de334ebec065769b77a5f775706b93f576588f7ed82adc'
  }
  'Arm64' {
    $url = 'https://github.com/arran4/pull-packager/releases/download/v0.0.14/pull-packager_0.0.14_windows_arm64.zip'
    $checksum = '5ef372536eb58a7e7d92388be94525d5c819a897ebafd16784fcd1d446841640'
  }
  default { throw "Unsupported architecture: $arch" }
}
Install-ChocolateyZipPackage -PackageName 'pull-packager' -Url $url -Checksum $checksum -ChecksumType 'sha256' -UnzipLocation $toolsDir
if (-not (Test-Path (Join-Path $toolsDir 'pull-packager.exe') -PathType Leaf)) {
  throw 'Expected executable missing from downloaded archive'
}
