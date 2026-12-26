param([int]$Port = 8088)
$root = Split-Path -Parent $MyInvocation.MyCommand.Path

# Detect local Wi-Fi / LAN IPv4
$ip = (Get-NetIPAddress -AddressFamily IPv4 | Where-Object {
    $_.IPAddress -notlike '127.*' -and $_.IPAddress -notlike '169.254.*' -and $_.PrefixOrigin -ne 'WellKnown'
} | Select-Object -First 1 -ExpandProperty IPAddress)
if (-not $ip) { $ip = "localhost" }

$listener = New-Object System.Net.HttpListener
try {
    $listener.Prefixes.Add("http://+:$Port/")
    $listener.Start()
} catch {
    $listener = New-Object System.Net.HttpListener
    $listener.Prefixes.Add("http://localhost:$Port/")
    $listener.Start()
    Write-Host "NOTE: Bound to localhost only. For phone Wi-Fi access, run as Administrator or allow port $Port." -ForegroundColor Yellow
}

Write-Host ""
Write-Host "==================================================" -ForegroundColor DarkYellow
Write-Host "   HOOTERS WING IT — MOBILE ARCADE SERVER LIVE!   " -ForegroundColor Yellow
Write-Host "==================================================" -ForegroundColor DarkYellow
Write-Host "  On this PC   : http://localhost:$Port/" -ForegroundColor Cyan
Write-Host "  On your Phone: http://${ip}:$Port/" -ForegroundColor Green
Write-Host "  (Make sure phone & PC are on the same Wi-Fi!)" -ForegroundColor Gray
Write-Host "  Press Ctrl+C to stop." -ForegroundColor Gray
Write-Host ""

$mimeTypes = @{
    '.html' = 'text/html; charset=utf-8'
    '.js'   = 'application/javascript; charset=utf-8'
    '.json' = 'application/manifest+json; charset=utf-8'
    '.png'  = 'image/png'
    '.jpg'  = 'image/jpeg'
    '.css'  = 'text/css'
    '.svg'  = 'image/svg+xml'
}

try {
    while ($listener.IsListening) {
        $ctx = $listener.GetContext()
        $reqPath = [Uri]::UnescapeDataString($ctx.Request.Url.AbsolutePath.TrimStart('/'))
        if ([string]::IsNullOrWhiteSpace($reqPath)) { $reqPath = 'index.html' }
        $fullPath = Join-Path $root $reqPath
        if ((Test-Path $fullPath) -and -not (Get-Item $fullPath).PSIsContainer) {
            $ext = [System.IO.Path]::GetExtension($fullPath).ToLowerInvariant()
            $ctx.Response.ContentType = if ($mimeTypes.ContainsKey($ext)) { $mimeTypes[$ext] } else { 'application/octet-stream' }
            $bytes = [System.IO.File]::ReadAllBytes($fullPath)
            $ctx.Response.ContentLength64 = $bytes.Length
            $ctx.Response.OutputStream.Write($bytes, 0, $bytes.Length)
        } else {
            $ctx.Response.StatusCode = 404
        }
        $ctx.Response.OutputStream.Close()
    }
} finally {
    $listener.Stop()
}
