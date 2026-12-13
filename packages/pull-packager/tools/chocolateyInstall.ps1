$ErrorActionPreference = 'Stop'
$toolsDir = Split-Path -Parent $MyInvocation.MyCommand.Definition
$arch = [System.Runtime.InteropServices.RuntimeInformation]::OSArchitecture.ToString()
switch ($arch) {
  'X64' {
    $url = 'https://github.com/arran4/pull-packager/releases/download/v0.1.11/pull-packager_0.1.11_windows_amd64.zip'
    $checksum = '44320a6e7def817051a0c8ca39a4b970bbcca8eebb3bba739a0ac2c6a23c6004'
  }
  'Arm64' {
    $url = 'https://github.com/arran4/pull-packager/releases/download/v0.1.11/pull-packager_0.1.11_windows_arm64.zip'
    $checksum = '02f3cb40f189ff35997ed5d32a264fbc948460d77e70ce906da6cbec80383c8d'
  }
  default { throw "Unsupported architecture: $arch" }
}
Install-ChocolateyZipPackage -PackageName 'pull-packager' -Url $url -Checksum $checksum -ChecksumType 'sha256' -UnzipLocation $toolsDir
if (-not (Test-Path (Join-Path $toolsDir 'pull-packager.exe') -PathType Leaf)) {
  throw 'Expected executable missing from downloaded archive'
}

