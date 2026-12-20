# Makes the DLAA mod (BunkerDLAA, dbghelp.dll) load ReShade64.dll together with itself.
# Amnesia: The Bunker needs this because DLSS 5 only keeps running when ReShade sees OpenGL and DirectX 12 at the
# same time. ReShade does that only when its file is not called opengl32.dll or dxgi.dll.
#
# It changes only the mod's dbghelp.dll in this folder. No game file is touched.
# The original is kept as dbghelp_original.dll. To undo: delete dbghelp.dll and rename dbghelp_original.dll back.
param([string]$Folder = $PSScriptRoot)
$ErrorActionPreference = 'Stop'
$dll = 'ReShade64.dll'; $function = 'ReShadeRegisterAddon'

function Stop-With($text) { Write-Host ''; Write-Host "STOPPED: $text" -ForegroundColor Red; exit 1 }
function U16($o) { [int][BitConverter]::ToUInt16($d, $o) }
function U32($o) { [long][BitConverter]::ToUInt32($d, $o) }
function Set-U16($a, $o, $v) { [BitConverter]::GetBytes([uint16]$v).CopyTo($a, $o) }
function Set-U32($a, $o, $v) { [BitConverter]::GetBytes([uint32]$v).CopyTo($a, $o) }
function Align($v, $a) { [long]([math]::Ceiling($v / $a) * $a) }

$target = Join-Path $Folder 'dbghelp.dll'; $backup = Join-Path $Folder 'dbghelp_original.dll'
if (-not (Test-Path -LiteralPath (Join-Path $Folder 'AmnesiaTheBunker.exe'))) { Stop-With 'Put both Patch-DLAA files into the game folder, next to AmnesiaTheBunker.exe.' }
if (Get-Process AmnesiaTheBunker -ErrorAction SilentlyContinue) { Stop-With 'Close the game first.' }
if (-not (Test-Path -LiteralPath $target)) { Stop-With 'dbghelp.dll is missing. Install the DLAA mod first.' }
if (-not (Test-Path -LiteralPath (Join-Path $Folder $dll))) { Stop-With 'ReShade64.dll is missing. Install ReShade first and rename opengl32.dll to ReShade64.dll.' }

[byte[]]$d = [IO.File]::ReadAllBytes($target)
if ([Text.Encoding]::ASCII.GetString($d).Contains($function)) { Write-Host 'Already patched. Nothing to do.' -ForegroundColor Green; exit 0 }
if (-not [Text.Encoding]::ASCII.GetString($d).Contains('BunkerDLAA')) { Stop-With 'This dbghelp.dll is not the one from the DLAA mod.' }

# Read the list of DLLs the mod already loads.
$pe = U32 0x3c; $opt = $pe + 24
if ((U16 $opt) -ne 0x20b) { Stop-With 'This is not a 64-bit file.' }
$count = U16 ($pe + 6); $table = $opt + (U16 ($pe + 20))
$sectionAlign = U32 ($opt + 32); $fileAlign = U32 ($opt + 36); $headers = U32 ($opt + 60)
$new = $table + $count * 40
if ($new + 40 -gt $headers) { Stop-With 'No room in the file for the change.' }
for ($i = $new; $i -lt $new + 40; $i++) { if ($d[$i] -ne 0) { Stop-With 'No room in the file for the change.' } }
$importRva = U32 ($opt + 120); $importAt = -1; $end = 0
for ($i = 0; $i -lt $count; $i++) {
    $s = $table + $i * 40; $size = [math]::Max((U32 ($s + 8)), (U32 ($s + 16))); $va = U32 ($s + 12)
    if ($importRva -ge $va -and $importRva -lt $va + $size) { $importAt = (U32 ($s + 20)) + $importRva - $va }
    $end = [math]::Max($end, $va + $size)
}
if ($importAt -lt 0) { Stop-With 'The list of DLLs was not found.' }
$old = 0; while ((U32 ($importAt + $old * 20 + 12)) -ne 0) { $old++ }

# Build the same list with ReShade64.dll added at the end, in a new section.
$va = Align $end $sectionAlign
$ilt = Align (($old + 2) * 20) 16; $iat = $ilt + 16; $hint = $iat + 16
$name = Align ($hint + 2 + $function.Length + 1) 2
$length = $name + $dll.Length + 1
$body = New-Object byte[] (Align $length $fileAlign)
[Array]::Copy($d, $importAt, $body, 0, $old * 20)
$e = $old * 20
Set-U32 $body $e ($va + $ilt); Set-U32 $body ($e + 12) ($va + $name); Set-U32 $body ($e + 16) ($va + $iat)
Set-U32 $body $ilt ($va + $hint); Set-U32 $body $iat ($va + $hint)
[Text.Encoding]::ASCII.GetBytes($function).CopyTo($body, [int]($hint + 2))
[Text.Encoding]::ASCII.GetBytes($dll).CopyTo($body, [int]$name)

$raw = Align $d.Length $fileAlign
$out = New-Object byte[] ($raw + $body.Length)
$d.CopyTo($out, 0); $body.CopyTo($out, [int]$raw)
[Text.Encoding]::ASCII.GetBytes('.rsload').CopyTo($out, [int]$new)
Set-U32 $out ($new + 8) $length; Set-U32 $out ($new + 12) $va; Set-U32 $out ($new + 16) $body.Length
Set-U32 $out ($new + 20) $raw; Set-U32 $out ($new + 36) 3221225536
Set-U16 $out ($pe + 6) ($count + 1)
Set-U32 $out ($opt + 56) (Align ($va + $length) $sectionAlign)
Set-U32 $out ($opt + 64) 0
Set-U32 $out ($opt + 120) $va; Set-U32 $out ($opt + 124) (($old + 2) * 20)

if (-not (Test-Path -LiteralPath $backup)) { Copy-Item -LiteralPath $target -Destination $backup }
[IO.File]::WriteAllBytes($target, $out)
Write-Host 'DONE. The DLAA mod now loads ReShade64.dll too.' -ForegroundColor Green
Write-Host 'The original was kept as dbghelp_original.dll.'
