$ErrorActionPreference = 'Stop'
$toolsDir = Split-Path -Parent $MyInvocation.MyCommand.Definition
$arch = [System.Runtime.InteropServices.RuntimeInformation]::OSArchitecture.ToString()
switch ($arch) {
  'X64' {
    $url = 'https://github.com/arran4/lemmy_notify/releases/download/v0.0.6/lemmy_notify-0.0.6+10-windows.zip'
    $checksum = '84ecbba52627d18e681077ed993e4be4741ecba419c237b026d895f4d44ea748'
  }
  default { throw "Unsupported architecture: $arch" }
}
Install-ChocolateyZipPackage -PackageName 'lemmy-notify' -Url $url -Checksum $checksum -ChecksumType 'sha256' -UnzipLocation $toolsDir
if (-not (Test-Path (Join-Path $toolsDir 'lemmy_notify.exe') -PathType Leaf)) {
  throw 'Expected executable missing from downloaded archive'
}

