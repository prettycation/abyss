#Requires -Version 5.1
param([Parameter(Mandatory)][string]$ScoopSource)
$ErrorActionPreference = 'Stop'
$root = Join-Path $env:RUNNER_TEMP ('abyss-switch-' + [guid]::NewGuid().ToString('N'))
$env:SCOOP = Join-Path $root 'scoop'
$env:SCOOP_GLOBAL = Join-Path $root 'global'
$env:SCOOP_CACHE = Join-Path $root 'cache'
$env:XDG_CONFIG_HOME = Join-Path $root 'config'
$env:APPDATA = Join-Path $root 'profile\AppData\Roaming'
$env:LOCALAPPDATA = Join-Path $root 'profile\AppData\Local'
$env:USERPROFILE = Join-Path $root 'profile'
$bucketRoot = Join-Path $env:SCOOP 'buckets\abyss'
$serve = Join-Path $root 'downloads'
$profileData = Join-Path $env:APPDATA 'AbyssFixture'
$shared = Join-Path $env:SCOOP 'persist\@abgox.abyss'
$exe = (Get-Process -Id $PID).Path
$server = $null
function Assert-True([bool]$Condition, [string]$Message) {
    if (!$Condition) { throw $Message }
}
function Assert-Content([string]$Path, [string]$Expected) {
    Assert-True ([IO.File]::Exists($Path)) "Missing file: $Path"
    Assert-True ([IO.File]::ReadAllText($Path) -ceq $Expected) "Data changed: $Path"
}
function Invoke-GitChecked {
    & git @args
    if ($LASTEXITCODE -ne 0) { throw "git failed: $args ($LASTEXITCODE)" }
}
function Invoke-ScoopFixture {
    & $exe -NoProfile -ExecutionPolicy Bypass -File "$ScoopSource\bin\scoop.ps1" @args
    if ($LASTEXITCODE -ne 0) { throw "Scoop failed: $args ($LASTEXITCODE)" }
}
function New-FixtureBucket([string]$Path, [string]$Version) {
    $manifestDir = Join-Path $Path 'bucket\t\Test'
    [void][IO.Directory]::CreateDirectory($manifestDir)
    if (!(Test-Path -LiteralPath "$Path\util")) {
        Copy-Item -LiteralPath "$PSScriptRoot\..\util" -Destination $Path -Recurse
    }
    $payload = Join-Path $root "payload-$Version"
    [void][IO.Directory]::CreateDirectory("$payload\data")
    [IO.File]::WriteAllText("$payload\data\sentinel.txt", "default-$Version")
    [IO.File]::WriteAllText("$payload\config.ini", "default-$Version")
    $zip = "$serve\Test.Portable-$Version.zip"
    Compress-Archive -Path "$payload\*" -DestinationPath $zip
    $load = @('if (!$bucket) { $bucket = ''abyss'' }', '. $bucketsdir\$bucket\util\_.ps1')
    $m = [ordered]@{
        version = $Version
        description = 'Isolated bucket-switch test fixture'
        homepage = 'https://example.invalid'
        license = 'MIT'
        url = "http://127.0.0.1:$port/Test.Portable-$Version.zip"
        hash = (Get-FileHash -LiteralPath $zip -Algorithm SHA256).Hash.ToLowerInvariant()
        extract_to = 'app'
        persist = @(@('app\data', 'data'), @('app\config.ini', 'config.ini'))
        link = @('$env:APPDATA\AbyssFixture')
        pre_install = $load + @('A-Start-Install')
        post_install = $load + @('A-Complete-Install')
        pre_uninstall = $load + @('A-Start-Uninstall', 'A-Remove-Link')
        post_uninstall = $load + @('A-Complete-Uninstall')
    }
    [IO.File]::WriteAllText("$manifestDir\Test.Portable.json", ($m | ConvertTo-Json -Depth 20), [Text.UTF8Encoding]::new($false))
    if (!(Test-Path -LiteralPath "$Path\.git")) {
        Invoke-GitChecked -C $Path init --quiet --initial-branch=main
    }
    Invoke-GitChecked -C $Path add .
    Invoke-GitChecked -C $Path -c 'user.name=Fixture' -c 'user.email=fixture@example.invalid' commit --quiet -m "Fixture $Version"
}
try {
    foreach ($p in @("$env:SCOOP\shims", "$env:SCOOP\apps\scoop", $serve, "$env:XDG_CONFIG_HOME\scoop", $profileData, $env:LOCALAPPDATA, $env:SCOOP_GLOBAL, $env:SCOOP_CACHE)) {
        [void][IO.Directory]::CreateDirectory($p)
    }
    New-Item -ItemType Junction -Path "$env:SCOOP\apps\scoop\current" -Target $ScoopSource | Out-Null
    $env:Path = "$env:SCOOP\shims;$env:Path"
    $config = @{ root_path = $env:SCOOP; global_path = $env:SCOOP_GLOBAL; last_update = (Get-Date).ToString('o'); no_junction = $false; aria2_enabled = $false }
    [IO.File]::WriteAllText("$env:XDG_CONFIG_HOME\scoop\config.json", ($config | ConvertTo-Json), [Text.UTF8Encoding]::new($false))
    $listener = [Net.Sockets.TcpListener]::new([Net.IPAddress]::Loopback, 0)
    $listener.Start()
    $port = $listener.LocalEndpoint.Port
    $listener.Stop()
    $server = Start-Process -FilePath (Get-Command python).Source -ArgumentList @('-m','http.server',"$port",'--bind','127.0.0.1','--directory',('"' + $serve + '"')) -PassThru -NoNewWindow
    $ready = $false
    for ($i = 0; $i -lt 30; $i++) {
        try { $null = Invoke-WebRequest -Uri "http://127.0.0.1:$port/" -UseBasicParsing -TimeoutSec 2; $ready = $true; break } catch { Start-Sleep -Milliseconds 500 }
    }
    Assert-True $ready 'Fixture server not ready'
    $old = Join-Path $root 'old'
    $new = Join-Path $root 'new'
    New-FixtureBucket $old '1.0'
    Invoke-GitChecked clone --quiet $old $new
    New-FixtureBucket $new '2.0'
    # Map two URL identities to local Git repositories without touching GitHub
    # or the runner's global Git configuration.
    $env:GIT_CONFIG_COUNT = '2'
    $env:GIT_CONFIG_KEY_0 = 'url.' + $old.Replace('\','/') + '.insteadOf'
    $env:GIT_CONFIG_VALUE_0 = 'https://example.invalid/abgox/abyss.git'
    $env:GIT_CONFIG_KEY_1 = 'url.' + $new.Replace('\','/') + '.insteadOf'
    $env:GIT_CONFIG_VALUE_1 = 'https://example.invalid/prettycation/abyss.git'
    Invoke-ScoopFixture bucket add abyss $env:GIT_CONFIG_VALUE_0
    [IO.File]::WriteAllText("$profileData\sentinel.txt", 'external-user-data')
    Invoke-ScoopFixture install abyss/Test.Portable
    $current = "$env:SCOOP\apps\Test.Portable\current"
    $private = "$env:SCOOP\persist\Test.Portable"
    Assert-True (Test-Path -LiteralPath "$current\app\data\sentinel.txt") 'Installation failed'
    [IO.File]::WriteAllText("$current\app\data\sentinel.txt", 'private-user-data')
    [IO.File]::WriteAllText("$current\app\config.ini", 'private-user-config')
    Assert-True ((Get-Item -LiteralPath $profileData -Force).LinkType -eq 'Junction') 'Shared junction missing'
    $actualShared = @((Get-Item -LiteralPath $profileData -Force).Target)[0]
    Assert-True ($actualShared.StartsWith($shared + '\', [StringComparison]::OrdinalIgnoreCase)) 'Shared persistence namespace changed'
    # Preferred migration: retain the existing Git checkout and update only origin.
    $oldCommit = (Invoke-GitChecked -C $bucketRoot rev-parse HEAD).Trim()
    Invoke-GitChecked -C $bucketRoot remote set-url origin $env:GIT_CONFIG_VALUE_1
    Assert-True ((Invoke-GitChecked -C $bucketRoot config --get remote.origin.url).Trim() -eq $env:GIT_CONFIG_VALUE_1) 'Origin URL was not updated'
    Invoke-GitChecked -C $bucketRoot pull --ff-only origin main
    Invoke-GitChecked -C $bucketRoot merge-base --is-ancestor $oldCommit HEAD
    Assert-True (Test-Path -LiteralPath "$bucketRoot\bucket\t\Test\Test.Portable.json") 'Nested manifest not found after remote switch'
    Invoke-ScoopFixture update Test.Portable
    Assert-True (Test-Path -LiteralPath "$env:SCOOP\apps\Test.Portable\2.0") 'Remote-only migration did not update the app'
    Assert-Content "$current\app\data\sentinel.txt" 'private-user-data'
    Assert-Content "$current\app\config.ini" 'private-user-config'
    Assert-Content "$profileData\sentinel.txt" 'external-user-data'
    Assert-True (@((Get-Item -LiteralPath $profileData -Force).Target)[0] -eq $actualShared) 'Remote-only migration changed the shared target'
    # Also cover the existing remove/re-add fallback against a later release.
    New-FixtureBucket $new '3.0'
    Invoke-ScoopFixture bucket rm abyss
    Assert-True (!(Test-Path -LiteralPath $bucketRoot)) 'Old bucket still exists'
    Assert-Content "$private\data\sentinel.txt" 'private-user-data'
    Assert-Content "$actualShared\sentinel.txt" 'external-user-data'
    Invoke-ScoopFixture bucket add abyss $env:GIT_CONFIG_VALUE_1
    Assert-True (Test-Path -LiteralPath "$bucketRoot\bucket\t\Test\Test.Portable.json") 'Nested manifest not restored'
    Invoke-ScoopFixture update Test.Portable
    Assert-True (Test-Path -LiteralPath "$env:SCOOP\apps\Test.Portable\3.0") 'Fallback migration did not update the app'
    Assert-Content "$current\app\data\sentinel.txt" 'private-user-data'
    Assert-Content "$current\app\config.ini" 'private-user-config'
    Assert-Content "$private\data\sentinel.txt" 'private-user-data'
    Assert-Content "$profileData\sentinel.txt" 'external-user-data'
    Assert-Content "$actualShared\sentinel.txt" 'external-user-data'
    Assert-True (@((Get-Item -LiteralPath $profileData -Force).Target)[0] -eq $actualShared) 'Shared junction target changed'
    Write-Host 'Remote URL replacement, remove/re-add fallback, native updates and persistence passed.'
} finally {
    if ($server -and !$server.HasExited) { Stop-Process -Id $server.Id -Force }
    # Disposable runner: preserve fixture state for diagnostics.
}
