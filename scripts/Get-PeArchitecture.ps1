[CmdletBinding()]
param(
    [Parameter(Mandatory = $true, Position = 0, ValueFromPipeline = $true)]
    [string[]]$Path
)

process {
    foreach ($item in $Path) {
        $resolved = Resolve-Path -LiteralPath $item -ErrorAction Stop
        $bytes = [System.IO.File]::ReadAllBytes($resolved.Path)

        if ($bytes.Length -lt 0x40 -or $bytes[0] -ne 0x4D -or $bytes[1] -ne 0x5A) {
            throw "'$item' is not a valid DOS/PE image."
        }

        $peOffset = [BitConverter]::ToInt32($bytes, 0x3C)
        if ($peOffset -lt 0 -or ([long]$peOffset + 6) -gt $bytes.Length) {
            throw "'$item' contains an invalid PE header offset."
        }

        $signature = [BitConverter]::ToUInt32($bytes, $peOffset)
        if ($signature -ne 0x00004550) {
            throw "'$item' does not contain a valid PE signature."
        }

        $machine = [BitConverter]::ToUInt16($bytes, $peOffset + 4)
        $architecture = switch ($machine) {
            0x014C { 'x86 (I386)' }
            0x8664 { 'x64 (AMD64)' }
            0xAA64 { 'ARM64' }
            default { 'Unknown' }
        }
        $signatureStatus = (Get-AuthenticodeSignature -LiteralPath $resolved.Path -ErrorAction Stop).Status

        [pscustomobject]@{
            Path             = $resolved.Path
            PEOffset         = ('0x{0:X}' -f $peOffset)
            Machine          = ('0x{0:X4}' -f $machine)
            Architecture     = $architecture
            Authenticode     = $signatureStatus
            LengthBytes      = $bytes.Length
        }
    }
}
