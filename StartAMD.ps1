# Start AMD Adrenalin
Start-Process "C:\Program Files\AMD\CNext\CNext\RadeonSoftware.exe"

# Wait for the RadeonSoftware window and close to tray
for ($i = 0; $i -lt 120; $i++) {
    Start-Sleep -Milliseconds 500
    
    $radeonProc = Get-Process -Name "RadeonSoftware" -ErrorAction SilentlyContinue | 
                  Where-Object { $_.MainWindowHandle -ne [IntPtr]::Zero } |
                  Select-Object -First 1
    
    if ($radeonProc) {
        $radeonProc.CloseMainWindow() | Out-Null
        break
    }
}