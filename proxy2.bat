@echo off
cls
title Proxy Enabler with Authentication

:: ==================== ضع بياناتك هنا ====================
set PROXY_IP=10.112.66.26
set PROXY_PORT=8080
set USERNAME=sona15150
set PASSWORD=Inf@@002008
:: ========================================================

echo [1/3] Saving credentials to Windows Vault...
:: حفظ اسم المستخدم med وكلمة المرور @200 في خزنة الويندوز الآمنة
cmdkey /generic:"targetname=%PROXY_IP%" /user:"%USERNAME%" /pass:"%PASSWORD%" >nul

echo [2/3] Enabling Proxy in Registry...
:: تفعيل البروكسي وتعيين العنوان والبوابة
powershell -command "Set-ItemProperty -Path 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Internet Settings' -Name ProxyEnable -Value 1"
powershell -command "Set-ItemProperty -Path 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Internet Settings' -Name ProxyServer -Value '%PROXY_IP%:%PROXY_PORT%'"

echo [3/3] Refreshing Windows Settings...
:: تنشيط الإعدادات فوراً بدون إعادة تشغيل
powershell -command "$signature = '[DllImport(\"wininet.dll\")] public static extern bool InternetSetOption(IntPtr hInternet, int dwOption, IntPtr lpBuffer, int dwBufferLength);'; $type = Add-Type -MemberDefinition $signature -Name WinInetUtils -Namespace WinInet -PassThru; $type::InternetSetOption([IntPtr]::Zero, 39, [IntPtr]::Zero, 0); $type::InternetSetOption([IntPtr]::Zero, 37, [IntPtr]::Zero, 0)"

echo.
echo ==================================================
echo تم تفعيل البروكسي وحفظ اسم med وباسوردك بنجاح!
echo ==================================================
echo.
exit
