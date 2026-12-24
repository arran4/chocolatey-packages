$ErrorActionPreference = 'Stop'
$toolsDir = Split-Path -Parent $MyInvocation.MyCommand.Definition
$arch = [System.Runtime.InteropServices.RuntimeInformation]::OSArchitecture.ToString()
switch ($arch) {
  'X64' {
    $url = 'https://github.com/arran4/pull-packager/releases/download/v0.1.17/pull-packager_0.1.17_windows_amd64.zip'
    $checksum = 'd6a9d3c906efee323dd75757e4f3edfdbaedd782861868765b35d73d59a0354b'
  }
  'Arm64' {
    $url = 'https://github.com/arran4/pull-packager/releases/download/v0.1.17/pull-packager_0.1.17_windows_arm64.zip'
    $checksum = '3218079f7bd2656c7e90cab22028019020f53b24f8192f29f1ffdbc59a65d9c1'
  }
  default { throw "Unsupported architecture: $arch" }
}
Install-ChocolateyZipPackage -PackageName 'pull-packager' -Url $url -Checksum $checksum -ChecksumType 'sha256' -UnzipLocation $toolsDir
if (-not (Test-Path (Join-Path $toolsDir 'pull-packager.exe') -PathType Leaf)) {
  throw 'Expected executable missing from downloaded archive'
}

