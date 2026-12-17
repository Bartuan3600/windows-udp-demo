param([int]$Port = 5000)

$udp = New-Object System.Net.Sockets.UdpClient $Port
$ep = New-Object System.Net.IPEndPoint ([System.Net.IPAddress]::Any, 0)
try {
    while ($true) {
        $bytes = $udp.Receive([ref]$ep)
        [System.Text.Encoding]::UTF8.GetString($bytes)
    }
} finally {
    $udp.Close()
}
