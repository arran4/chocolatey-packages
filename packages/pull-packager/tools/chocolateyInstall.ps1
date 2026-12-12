$ErrorActionPreference = 'Stop'
$toolsDir = Split-Path -Parent $MyInvocation.MyCommand.Definition
$arch = [System.Runtime.InteropServices.RuntimeInformation]::OSArchitecture.ToString()
switch ($arch) {
  'X64' {
    $url = 'https://github.com/arran4/pull-packager/releases/download/v0.1.5/pull-packager_0.1.5_windows_amd64.zip'
    $checksum = '8a93b1e39708621a8c781e83aa2384a329a79b85a57a40ebec13a35cdcd206c7'
  }
  'Arm64' {
    $url = 'https://github.com/arran4/pull-packager/releases/download/v0.1.5/pull-packager_0.1.5_windows_arm64.zip'
    $checksum = '34bea228b56fe71a344fa662c1a807ac5888cf217fabcc5364a95da88dde543c'
  }
  default { throw "Unsupported architecture: $arch" }
}
Install-ChocolateyZipPackage -PackageName 'pull-packager' -Url $url -Checksum $checksum -ChecksumType 'sha256' -UnzipLocation $toolsDir
if (-not (Test-Path (Join-Path $toolsDir 'pull-packager.exe') -PathType Leaf)) {
  throw 'Expected executable missing from downloaded archive'
}

