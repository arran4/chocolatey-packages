$ErrorActionPreference = 'Stop'
$toolsDir = Split-Path -Parent $MyInvocation.MyCommand.Definition
$arch = [System.Runtime.InteropServices.RuntimeInformation]::OSArchitecture.ToString()
switch ($arch) {
  'X64' {
    $url = 'https://github.com/arran4/rntocase/releases/download/v0.3.7/rntocase_0.3.7_windows_amd64.zip'
    $checksum = '02552804d9a34b559313d68e67af035b06fb9ecf7a60c4f591790574f3584f82'
  }
  'Arm64' {
    $url = 'https://github.com/arran4/rntocase/releases/download/v0.3.7/rntocase_0.3.7_windows_arm64.zip'
    $checksum = '922e1d57cebb585150d96b113c788837fc108d9d8065a02ff8cc70af94e91522'
  }
  default { throw "Unsupported architecture: $arch" }
}
Install-ChocolateyZipPackage -PackageName 'rntocase' -Url $url -Checksum $checksum -ChecksumType 'sha256' -UnzipLocation $toolsDir
if (-not (Test-Path (Join-Path $toolsDir 'rntocase.exe') -PathType Leaf)) {
  throw 'Expected executable missing from downloaded archive'
}

