param(
    [Parameter(Mandatory = $true)][string]$ReceiverIP,
    [string]$Message = "Hallo von Windows!",
    [int]$Port = 5000
)

$udp = New-Object System.Net.Sockets.UdpClient
try {
    $bytes = [System.Text.Encoding]::UTF8.GetBytes($Message)
    [void]$udp.Send($bytes, $bytes.Length, $ReceiverIP, $Port)
} finally {
    $udp.Close()
}
