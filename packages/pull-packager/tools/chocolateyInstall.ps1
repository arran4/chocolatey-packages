$ErrorActionPreference = 'Stop'
$toolsDir = Split-Path -Parent $MyInvocation.MyCommand.Definition
$arch = [System.Runtime.InteropServices.RuntimeInformation]::OSArchitecture.ToString()
switch ($arch) {
  'X64' {
    $url = 'https://github.com/arran4/pull-packager/releases/download/v0.1.14/pull-packager_0.1.14_windows_amd64.zip'
    $checksum = '5f3cb895d721dfe8489ad72c39d1996964a893bbc86e9eb8b32f6c33aba067ba'
  }
  'Arm64' {
    $url = 'https://github.com/arran4/pull-packager/releases/download/v0.1.14/pull-packager_0.1.14_windows_arm64.zip'
    $checksum = 'a7b84f6e6a9a2471e6cf4c4c1e40ab8efd1fa4fb783bb03659ae661ae3611cc4'
  }
  default { throw "Unsupported architecture: $arch" }
}
Install-ChocolateyZipPackage -PackageName 'pull-packager' -Url $url -Checksum $checksum -ChecksumType 'sha256' -UnzipLocation $toolsDir
if (-not (Test-Path (Join-Path $toolsDir 'pull-packager.exe') -PathType Leaf)) {
  throw 'Expected executable missing from downloaded archive'
}

