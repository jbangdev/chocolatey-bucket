# Generated with JReleaser 1.28.0-SNAPSHOT at 2026-12-07T19:52:38.221099053Z
$tools = Split-Path $MyInvocation.MyCommand.Definition
$package = Split-Path $tools
$app_home = Join-Path $package 'jbang-0.145.0'
$app_exe = Join-Path $app_home 'bin/jbang.cmd'

Install-ChocolateyZipPackage `
    -PackageName 'jbang' `
    -Url 'https://github.com/jbangdev/jbang/releases/download/v0.145.0/jbang-0.145.0.zip' `
    -Checksum 'c3f279d43b9054c8a64d56b1fb64ddc68aced6c0b3989a1c2ae9792f617a3557' `
    -ChecksumType 'sha256' `
    -UnzipLocation $package

Install-BinFile -Name 'jbang' -Path $app_exe
