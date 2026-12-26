$ErrorActionPreference = 'Stop'
$toolsDir = Split-Path -Parent $MyInvocation.MyCommand.Definition
$arch = [System.Runtime.InteropServices.RuntimeInformation]::OSArchitecture.ToString()
switch ($arch) {
  'X64' {
    $url = 'https://github.com/arran4/flutter_google_datastore/releases/download/v0.1.56/flutter_google_datastore-0.1.56-windows.zip'
    $checksum = '601f5aa660e07bf51db3ae09bfd90aac955f8159177aa85857261e93b09dad33'
  }
  default { throw "Unsupported architecture: $arch" }
}
Install-ChocolateyZipPackage -PackageName 'flutter-google-datastore' -Url $url -Checksum $checksum -ChecksumType 'sha256' -UnzipLocation $toolsDir
if (-not (Test-Path (Join-Path $toolsDir 'flutter_google_datastore.exe') -PathType Leaf)) {
  throw 'Expected executable missing from downloaded archive'
}

