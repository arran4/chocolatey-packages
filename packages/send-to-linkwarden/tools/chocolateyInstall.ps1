$ErrorActionPreference = 'Stop'
$toolsDir = Split-Path -Parent $MyInvocation.MyCommand.Definition
$arch = [System.Runtime.InteropServices.RuntimeInformation]::OSArchitecture.ToString()
switch ($arch) {
  'X64' {
    $url = 'https://github.com/arran4/send_to_linkwarden/releases/download/v1.0.13/send_to_linkwarden-1.0.13+352-windows.zip'
    $checksum = '8d500807c82fd168fabcedc3e3c1eb27473caa95072c30e19fc86e80e72fffdc'
  }
  default { throw "Unsupported architecture: $arch" }
}
Install-ChocolateyZipPackage -PackageName 'send-to-linkwarden' -Url $url -Checksum $checksum -ChecksumType 'sha256' -UnzipLocation $toolsDir
if (-not (Test-Path (Join-Path $toolsDir 'send_to_linkwarden.exe') -PathType Leaf)) {
  throw 'Expected executable missing from downloaded archive'
}

