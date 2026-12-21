# Türkçe kurulum yardımcısı • Ufuk Efe Kaya • 21 Aralık 2026
# İstemci yapılandırmasına yazmaz, sunucuyu başlatmaz.
[CmdletBinding()]
param(
    [ValidateSet('json','toml')][string]$Bicim = 'json',
    [switch]$Indir,
    [string]$Zip
)
$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest
function Require-File([string]$Path) {
    if (-not (Test-Path -LiteralPath $Path -PathType Leaf)) {
        throw "Dosya bulunamadı. README'deki kurulum bölümünü izleyin. $Path"
    }
}
$repo = Split-Path -Parent $PSScriptRoot
$id = 'schneider-vijeo'
$server = [ordered]@{ command = ''; args = @() }

# Sabit sürümü yalnızca istenirse indir. İmza yerine SHA-256 bütünlük denetimi yapılır.
$url = 'https://github.com/jcostasuarez/vijeo-mcp/releases/download/v1.0.0/vijeo-mcp-1.0.0.zip'
$sha256 = '65c46333717666a393b965c1525dc13dbd3a892d6c65e235f4156d80373793b6'
$root = Join-Path $PSScriptRoot 'paket-v1.0.0'
$server.command = Join-Path $root 'vijeo-mcp/vijeo-mcp.exe'
$server.args = @('--profile','offline')
if ($Indir -or $Zip) {
    if ($Indir -and $Zip) { throw 'Yalnızca -Indir veya -Zip kullanın.' }
    if (Test-Path -LiteralPath $root) { throw "Paket klasörü zaten var. Ayar için -Indir ve -Zip olmadan çalıştırın. $root" }
    $temp = Join-Path $PSScriptRoot ('.gecici-' + [guid]::NewGuid().ToString('N'))
    $null = New-Item -ItemType Directory -Path $temp
    try {
        if ($Indir) {
            $Zip = Join-Path $temp 'paket.zip'
            $ProgressPreference = 'SilentlyContinue'
            Invoke-WebRequest -UseBasicParsing -Uri $url -OutFile $Zip
        }
        Require-File $Zip
        if ((Get-FileHash -LiteralPath $Zip -Algorithm SHA256).Hash -ne $sha256) {
            throw 'SHA-256 eşleşmedi. Paket açılmadı. Belgede belirtilen orijinal ZIP dosyasını kullanın.'
        }
        $stage = Join-Path $temp 'icerik'
        Expand-Archive -LiteralPath $Zip -DestinationPath $stage
        Require-File (Join-Path $stage 'vijeo-mcp/vijeo-mcp.exe')
        [IO.Directory]::Move($stage, $root)
    } finally {
        if (Test-Path -LiteralPath $temp) { Remove-Item -LiteralPath $temp -Recurse -Force }
    }
}
Require-File (Join-Path $root 'vijeo-mcp/vijeo-script-x86.exe')
Require-File $server.command
if ($Bicim -eq 'json') {
    $servers = [ordered]@{}
    $servers[$id] = $server
    [ordered]@{ mcpServers = $servers } | ConvertTo-Json -Depth 8
} else {
    # Windows yollarını TOML temel dizgisi olarak yaz. Boş argüman dizisi de geçerlidir.
    function Quote-Toml([string]$Text) {
        return '"' + $Text.Replace('\','\\').Replace('"','\"') + '"'
    }
    "[mcp_servers.$id]"
    'command = ' + (Quote-Toml $server.command)
    $values = @($server.args | ForEach-Object { Quote-Toml $_ })
    'args = [' + ($values -join ', ') + ']'
    if ($server.Contains('env')) {
        "[mcp_servers.$id.env]"
        foreach ($item in $server.env.GetEnumerator()) { $item.Key + ' = ' + (Quote-Toml $item.Value) }
    }
}
