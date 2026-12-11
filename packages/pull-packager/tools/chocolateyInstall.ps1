$ErrorActionPreference = 'Stop'
$toolsDir = Split-Path -Parent $MyInvocation.MyCommand.Definition
$arch = [System.Runtime.InteropServices.RuntimeInformation]::OSArchitecture.ToString()
switch ($arch) {
  'X64' {
    $url = 'https://github.com/arran4/pull-packager/releases/download/v0.0.8/pull-packager_0.0.8_windows_amd64.zip'
    $checksum = '8d9c735d4197a549c00a2b3a6a43b4a2dc963c3efe8e8a5ea4221a3a709111e5'
  }
  'Arm64' {
    $url = 'https://github.com/arran4/pull-packager/releases/download/v0.0.8/pull-packager_0.0.8_windows_arm64.zip'
    $checksum = '3e1ba78f5193aba59cf4ddaaf4d875806eef1e3c9f9e6c00af959e41db6d49be'
  }
  default { throw "Unsupported architecture: $arch" }
}
Install-ChocolateyZipPackage -PackageName 'pull-packager' -Url $url -Checksum $checksum -ChecksumType 'sha256' -UnzipLocation $toolsDir
if (-not (Test-Path (Join-Path $toolsDir 'pull-packager.exe') -PathType Leaf)) {
  throw 'Expected executable missing from downloaded archive'
}
