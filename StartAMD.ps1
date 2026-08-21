# AMD Adrenalin doesn't have a way to launch without a GUI, which I need for profiles to stay active.
# I have Task Scheduler set to run this at logon with a 15-second delay.
# In short: runs Adrenalin, waits for the main window, and closes it. 
# Make sure you have the System Tray icon enabled in software, or it'll actually just quit.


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
