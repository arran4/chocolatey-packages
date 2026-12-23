$ErrorActionPreference = 'Stop'
$toolsDir = Split-Path -Parent $MyInvocation.MyCommand.Definition
$arch = [System.Runtime.InteropServices.RuntimeInformation]::OSArchitecture.ToString()
switch ($arch) {
  'X64' {
    $url = 'https://github.com/arran4/lemmy_notify/releases/download/v0.0.8/lemmy_notify-0.0.8+32-windows.zip'
    $checksum = '722f520d88f2a77ea027ead1a675d8bfbbb90b0815c2831a5cb580d15957a6b3'
  }
  default { throw "Unsupported architecture: $arch" }
}
Install-ChocolateyZipPackage -PackageName 'lemmy-notify' -Url $url -Checksum $checksum -ChecksumType 'sha256' -UnzipLocation $toolsDir
if (-not (Test-Path (Join-Path $toolsDir 'lemmy_notify.exe') -PathType Leaf)) {
  throw 'Expected executable missing from downloaded archive'
}

