# neopatches - profile based patcher for classic PC game executables
# Windows 7 or newer (PowerShell 2.0+). No installation, no admin rights needed
# unless the game lives in "Program Files".
#
#   Easiest:  double-click neopatches.bat   (or drop your game .exe onto it)
#   Advanced: powershell -File neopatches.ps1 [-File <exe>] [-Game <folder>] [-Profile <name>]
#                                             [-Output <new exe>] [-Yes] [-Check] [-Restore] [-List]
#
# Everything the tool changes is described in plain text files under "games\".
# No game files are included: only the bytes that change.  No warranty.
[CmdletBinding()]
param(
  [Parameter(Position = 0)][string]$File,
  [string]$Game,
  [string]$Profile,
  [string]$Output,
  [switch]$Yes,
  [switch]$Check,
  [switch]$Restore,
  [switch]$List
)
$ErrorActionPreference = 'Stop'
$Root = Split-Path -Parent $MyInvocation.MyCommand.Path

# ---------------------------------------------------------------- helpers
function Sha256Of($bytes) {
  $h = [System.Security.Cryptography.SHA256]::Create()
  ([BitConverter]::ToString($h.ComputeHash($bytes)) -replace '-', '').ToLower()
}

function ReadInfo([string]$path) {
  # "key = value" lines; '#' starts a comment; a key may appear several times.
  $info = @{}
  foreach ($line in [System.IO.File]::ReadAllLines($path)) {
    $t = $line.Trim()
    if ($t -eq '' -or $t.StartsWith('#')) { continue }
    $i = $t.IndexOf('=')
    if ($i -lt 1) { continue }
    $k = $t.Substring(0, $i).Trim().ToLower()
    $v = $t.Substring($i + 1).Trim()
    if (-not $info.ContainsKey($k)) { $info[$k] = New-Object System.Collections.ArrayList }
    [void]$info[$k].Add($v)
  }
  return $info
}

function First($info, [string]$key) {
  if ($info.ContainsKey($key)) { return [string]$info[$key][0] }
  return ''
}

function ReadHunks([string]$path) {
  # "<hex offset>,<hex bytes>" lines. Emits one object per line.
  foreach ($line in [System.IO.File]::ReadAllLines($path)) {
    $t = $line.Trim()
    if ($t -match '^([0-9A-Fa-f]+),([0-9A-Fa-f]+)$') {
      $hex = $Matches[2]
      if ($hex.Length % 2 -ne 0) { throw ('Broken patch line (odd number of hex digits): ' + $t) }
      New-Object PSObject -Property @{ Offset = [Convert]::ToInt32($Matches[1], 16); Hex = $hex }
    }
  }
}

function GameNames {
  $dir = Join-Path $Root 'games'
  if (-not (Test-Path -LiteralPath $dir)) { return }
  foreach ($d in (Get-ChildItem -LiteralPath $dir | Where-Object { $_.PSIsContainer })) {
    if (Test-Path -LiteralPath (Join-Path $d.FullName 'game.txt')) { $d.Name }
  }
}

function ProfilesOf([string]$gameDir) {
  $dir = Join-Path $gameDir 'profiles'
  $items = @()
  foreach ($f in (Get-ChildItem -LiteralPath $dir -Filter '*.txt')) {
    $info = ReadInfo $f.FullName
    $order = 100
    [void][int]::TryParse((First $info 'order'), [ref]$order)
    $items += New-Object PSObject -Property @{
      Name = [System.IO.Path]::GetFileNameWithoutExtension($f.Name)
      Title = (First $info 'title'); Order = $order; Info = $info
    }
  }
  return ($items | Sort-Object Order, Name)
}

function PickIndex([string]$title, $labels, [int]$default) {
  if ($labels.Count -eq 1) { return 0 }
  Write-Host ''
  Write-Host $title
  for ($i = 0; $i -lt $labels.Count; $i++) { Write-Host ('  [' + ($i + 1) + '] ' + $labels[$i]) }
  while ($true) {
    $a = (Read-Host ('Type a number and press Enter (default ' + ($default + 1) + ')')).Trim()
    if ($a -eq '') { return $default }
    $n = 0
    if ([int]::TryParse($a, [ref]$n) -and $n -ge 1 -and $n -le $labels.Count) { return ($n - 1) }
    Write-Host 'Please type one of the numbers shown.'
  }
}

function AskForFile($gameInfo) {
  $target = First $gameInfo 'target'
  try {
    Add-Type -AssemblyName System.Windows.Forms
    $d = New-Object System.Windows.Forms.OpenFileDialog
    $d.Title = 'Select your ' + $target
    $d.Filter = $target + '|' + $target + '|All files|*.*'
    if ($gameInfo.ContainsKey('folders')) {
      foreach ($folders in $gameInfo['folders']) {
        foreach ($c in $folders.Split(';')) {
          $c = $c.Trim()
          if ($c -ne '' -and (Test-Path -LiteralPath $c)) { $d.InitialDirectory = $c; break }
        }
      }
    }
    if ($d.ShowDialog() -eq 'OK') { return $d.FileName }
    return $null
  } catch {
    return (Read-Host ('Full path of ' + $target))
  }
}

function MatchInput($gameInfo, [string]$sha) {
  # returns the label of the known input with this SHA-256, or $null
  if (-not $gameInfo.ContainsKey('input')) { return $null }
  foreach ($line in $gameInfo['input']) {
    $p = $line.Split('|')
    if ($p.Count -ge 2 -and $p[1].Trim().ToLower() -eq $sha) { return $p[0].Trim() }
  }
  return $null
}

function DoRestore([string]$file) {
  $backup = $file + '.original'
  if (-not (Test-Path -LiteralPath $backup)) { Stop-Here ('No backup found next to the file (' + $backup + ').') }
  Copy-Item -LiteralPath $backup -Destination $file -Force
  Write-Host ('Restored the original file from ' + $backup) -ForegroundColor Green
  exit 0
}

function Stop-Here([string]$message) {
  Write-Host ''
  Write-Host ('ERROR: ' + $message) -ForegroundColor Red
  exit 1
}

# ---------------------------------------------------------------- main
try {
  $games = @(GameNames)
  if ($games.Count -eq 0) { Stop-Here 'No games found. The "games" folder is missing or empty.' }

  if ($List) {
    foreach ($g in $games) {
      $gi = ReadInfo (Join-Path (Join-Path (Join-Path $Root 'games') $g) 'game.txt')
      Write-Host ($g + '  -  ' + (First $gi 'name'))
      foreach ($p in (ProfilesOf (Join-Path (Join-Path $Root 'games') $g))) { Write-Host ('    ' + $p.Name + '  -  ' + $p.Title) }
    }
    exit 0
  }

  Write-Host 'neopatches - profile based patcher for classic PC game executables'

  # 1) the file
  if ($File) {
    $File = (Resolve-Path -LiteralPath $File).Path
    if ($Restore) { DoRestore $File }
  }

  # 2) the game
  if (-not $Game) {
    if ($File) {
      # try to recognise the game from the file itself
      $sha0 = Sha256Of ([System.IO.File]::ReadAllBytes($File))
      foreach ($g in $games) {
        $gi = ReadInfo (Join-Path (Join-Path (Join-Path $Root 'games') $g) 'game.txt')
        if (MatchInput $gi $sha0) { $Game = $g; break }
      }
    }
  }
  if (-not $Game) {
    $labels = @()
    foreach ($g in $games) {
      $gi = ReadInfo (Join-Path (Join-Path (Join-Path $Root 'games') $g) 'game.txt')
      $labels += (First $gi 'name')
    }
    $Game = $games[(PickIndex 'Which game do you want to patch?' $labels 0)]
  }
  if ($games -notcontains $Game) { Stop-Here ('Unknown game "' + $Game + '". Known games: ' + ($games -join ', ')) }
  $gameDir = Join-Path (Join-Path $Root 'games') $Game
  $gameInfo = ReadInfo (Join-Path $gameDir 'game.txt')
  Write-Host ('Game: ' + (First $gameInfo 'name'))

  if (-not $File) {
    Write-Host ('A window will open: pick your ' + (First $gameInfo 'target') + ' (it is inside the game install folder).')
    $File = AskForFile $gameInfo
    if (-not $File) { Stop-Here 'No file selected.' }
    $File = (Resolve-Path -LiteralPath $File).Path
  }
  $backup = $File + '.original'

  # undo
  if ($Restore) { DoRestore $File }

  # 3) identify the file
  $data = [System.IO.File]::ReadAllBytes($File)
  $sha = Sha256Of $data
  Write-Host ('File: ' + $File)
  Write-Host ('SHA-256: ' + $sha)
  $label = MatchInput $gameInfo $sha
  if (-not $label) {
    # maybe it is already patched by this tool?
    foreach ($p in @(ProfilesOf $gameDir)) {
      if ($p.Info.ContainsKey('result')) {
        foreach ($line in $p.Info['result']) {
          $parts = $line.Split('|')
          if ($parts.Count -ge 2 -and $parts[1].Trim().ToLower() -eq $sha) {
            Write-Host ('This file already has the changes of the profile "' + $p.Name + '". Nothing to do.') -ForegroundColor Green
            exit 0
          }
        }
      }
    }
    Write-Host ''
    Write-Host 'This file is not one of the versions this tool knows. Known versions:'
    foreach ($line in $gameInfo['input']) {
      $p = $line.Split('|')
      Write-Host ('  - ' + $p[2].Trim())
      Write-Host ('    SHA-256 ' + $p[1].Trim())
    }
    Stop-Here 'Nothing was changed. First update the game to the official 1.5 European patch (see Step 0 in README.md).'
  }
  if ($Check) {
    Write-Host ('This file is a known version: ' + $label) -ForegroundColor Green
    exit 0
  }

  # 4) the profile
  $profiles = @(ProfilesOf $gameDir)
  if (-not $Profile) {
    $labels = @()
    foreach ($p in $profiles) { $labels += ($p.Name + '  -  ' + $p.Title) }
    $Profile = $profiles[(PickIndex 'Which profile do you want?' $labels 0)].Name
  }
  $chosen = $null
  foreach ($p in $profiles) { if ($p.Name -eq $Profile) { $chosen = $p } }
  if (-not $chosen) { Stop-Here ('Unknown profile "' + $Profile + '".') }
  $patchNames = @()
  foreach ($line in $chosen.Info['patches']) { foreach ($n in $line.Split(',')) { if ($n.Trim() -ne '') { $patchNames += $n.Trim() } } }

  # 5) show what will happen
  if ($Output) { $dest = $ExecutionContext.SessionState.Path.GetUnresolvedProviderPathFromPSPath($Output) } else { $dest = $File }
  Write-Host ''
  Write-Host ('Profile: ' + $chosen.Title)
  foreach ($n in $patchNames) {
    $pi = ReadInfo (Join-Path (Join-Path $gameDir 'patches') ($n + '.patch'))
    Write-Host ('  * ' + (First $pi 'title'))
  }
  if ($Output) { Write-Host ('A new file will be written to: ' + $dest) }
  else { Write-Host ('Your file will be updated, and a backup saved as: ' + $backup) }
  if (-not $Yes) {
    $a = (Read-Host 'Continue? [Y/n]').Trim().ToLower()
    if ($a -ne '' -and $a -ne 'y' -and $a -ne 'yes' -and $a -ne 's' -and $a -ne 'si') { Write-Host 'Cancelled. Nothing was changed.'; exit 0 }
  }

  # 6) apply
  $new = New-Object byte[] $data.Length
  [Array]::Copy($data, $new, $data.Length)
  foreach ($n in $patchNames) {
    $pp = Join-Path (Join-Path $gameDir 'patches') ($n + '.patch')
    if (-not (Test-Path -LiteralPath $pp)) { throw ('Patch file missing: ' + $pp) }
    foreach ($h in @(ReadHunks $pp)) {
      $len = [int]($h.Hex.Length / 2)
      if ($h.Offset + $len -gt $new.Length) { throw ('Patch "' + $n + '" does not fit this file.') }
      for ($i = 0; $i -lt $len; $i++) { $new[$h.Offset + $i] = [Convert]::ToByte($h.Hex.Substring(2 * $i, 2), 16) }
    }
  }

  # 7) check the result against the hash stored in the profile
  $newSha = Sha256Of $new
  $expected = $null
  if ($chosen.Info.ContainsKey('result')) {
    foreach ($line in $chosen.Info['result']) {
      $p = $line.Split('|')
      if ($p.Count -ge 2 -and $p[0].Trim() -eq $label) { $expected = $p[1].Trim().ToLower() }
    }
  }
  if ($expected -and $newSha -ne $expected) {
    throw 'The result does not match the expected one, so nothing was written. Please report this.'
  }
  if ($newSha -eq $sha) {
    Write-Host 'This file already has these changes. Nothing to do.' -ForegroundColor Green
    exit 0
  }

  # 8) write (never half-written: temp file first, then move)
  if (-not $Output) {
    if (-not (Test-Path -LiteralPath $backup)) {
      Copy-Item -LiteralPath $File -Destination $backup
      Write-Host ('Backup saved: ' + $backup)
    }
  } elseif (Test-Path -LiteralPath $dest) {
    throw ('The output file already exists: ' + $dest)
  }
  $tmp = $dest + '.neopatches-tmp'
  [System.IO.File]::WriteAllBytes($tmp, $new)
  Move-Item -LiteralPath $tmp -Destination $dest -Force

  Write-Host ''
  Write-Host ('Done: ' + $dest) -ForegroundColor Green
  if ($gameInfo.ContainsKey('note')) {
    Write-Host ''
    foreach ($n in $gameInfo['note']) { Write-Host ('Note: ' + $n) }
  }
  if (-not $Output) { Write-Host ('To undo: copy ' + $backup + ' over ' + $File + ' (see the README, section "Undo").') }
} catch {
  Write-Host ''
  Write-Host ('ERROR: ' + $_.Exception.Message) -ForegroundColor Red
  Write-Host 'If the game is inside "Program Files", right-click neopatches.bat and choose "Run as administrator".'
  exit 1
}
