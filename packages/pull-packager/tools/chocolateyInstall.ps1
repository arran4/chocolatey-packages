$ErrorActionPreference = 'Stop'
$toolsDir = Split-Path -Parent $MyInvocation.MyCommand.Definition
$arch = [System.Runtime.InteropServices.RuntimeInformation]::OSArchitecture.ToString()
switch ($arch) {
  'X64' {
    $url = 'https://github.com/arran4/pull-packager/releases/download/v0.1.19/pull-packager_0.1.19_windows_amd64.zip'
    $checksum = '35b0330b06d7e6f07064d3f946e76a939a8532cb7338e18e9823351df8792583'
  }
  'Arm64' {
    $url = 'https://github.com/arran4/pull-packager/releases/download/v0.1.19/pull-packager_0.1.19_windows_arm64.zip'
    $checksum = 'c2030de29639f2a7c8212748b300b8cc7ab5574b9ac57fc947fd9dfc1251f42f'
  }
  default { throw "Unsupported architecture: $arch" }
}
Install-ChocolateyZipPackage -PackageName 'pull-packager' -Url $url -Checksum $checksum -ChecksumType 'sha256' -UnzipLocation $toolsDir
if (-not (Test-Path (Join-Path $toolsDir 'pull-packager.exe') -PathType Leaf)) {
  throw 'Expected executable missing from downloaded archive'
}

