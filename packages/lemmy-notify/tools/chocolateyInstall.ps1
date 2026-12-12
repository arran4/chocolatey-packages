$ErrorActionPreference = 'Stop'
$toolsDir = Split-Path -Parent $MyInvocation.MyCommand.Definition
$arch = [System.Runtime.InteropServices.RuntimeInformation]::OSArchitecture.ToString()
switch ($arch) {
  'X64' {
    $url = 'https://github.com/arran4/lemmy_notify/releases/download/v0.0.7/lemmy_notify-0.0.7+24-windows.zip'
    $checksum = 'eaa96bf60ab8ba2f32e6ece8a478bff4dd54c6784aeaa73d3b027d3a1d663cd3'
  }
  default { throw "Unsupported architecture: $arch" }
}
Install-ChocolateyZipPackage -PackageName 'lemmy-notify' -Url $url -Checksum $checksum -ChecksumType 'sha256' -UnzipLocation $toolsDir
if (-not (Test-Path (Join-Path $toolsDir 'lemmy_notify.exe') -PathType Leaf)) {
  throw 'Expected executable missing from downloaded archive'
}

