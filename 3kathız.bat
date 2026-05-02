@echo off
echo Sistem performans ayarlari yapiliyor...
echo.

:: En iyi performans için görsel efektleri kapatma
echo Goruntu efektleri devre disi birakiliyor...
reg add "HKCU\Control Panel\Desktop" /v VisualFXSetting /t REG_DWORD /d 2 /f
reg add "HKCU\Control Panel\Desktop" /v MinAnimate /t REG_DWORD /d 0 /f
reg add "HKCU\Control Panel\Desktop" /v UserPreferencesMask /t REG_BINARY /d 9000000001003C0000000000000000000000000000 /f

:: Diğer görsel efektleri devre dışı bırakma
echo Diğer goruntu efektleri devre disi birakiliyor...
reg add "HKCU\Control Panel\Desktop" /v FontSmoothing /t REG_DWORD /d 0 /f
reg add "HKCU\Control Panel\Desktop" /v FontSmoothingType /t REG_DWORD /d 0 /f
reg add "HKCU\Control Panel\Desktop" /v FontSmoothingOrientation /t REG_DWORD /d 0 /f

:: Animasyonları devre dışı bırakma
reg add "HKCU\Control Panel\Desktop" /v MinAnimate /t REG_DWORD /d 0 /f

:: Sayfa dosyasının boyutunu sistem yönetimine bırakma (Performansı artırmak için)
echo Sayfa dosyasinin boyutu sistem yonetimine birakiliyor...
systempropertiesperformance.exe

:: Hızlı Başlatmayı Devre Dışı Bırakma
echo Hizli baslatma devre disi birakiliyor...
reg add "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v Start_UseShowClassicMode /t REG_DWORD /d 0 /f

:: Windows Defender'ı devre dışı bırakma
echo Windows Defender devre disi birakiliyor...
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows Defender" /v DisableAntiSpyware /t REG_DWORD /d 1 /f

:: Sistem Geri Yükleme'yi devre dışı bırakma
echo Sistem geri yukleme devre disi birakiliyor...
reg add "HKLM\Software\Policies\Microsoft\Windows NT\SystemRestore" /v DisableSR /t REG_DWORD /d 1 /f

:: Windows Update'i devre dışı bırakma
echo Windows Update devre disi birakiliyor...
sc stop wuauserv
sc config wuauserv start= disabled

:: Hızlı kullanıcı değiştirmeyi devre dışı bırakma
echo Hızlı kullanici degistirme devre disi birakiliyor...
reg add "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System" /v HideFastUserSwitching /t REG_DWORD /d 1 /f

:: Başlangıç uygulamalarını kapatma
echo Baslangic uygulamalari kapatiliyor...

:: Başlangıç klasöründeki uygulamaları devre dışı bırakma (Genel)
reg delete "HKCU\Software\Microsoft\Windows\CurrentVersion\Run" /f
reg delete "HKLM\Software\Microsoft\Windows\CurrentVersion\Run" /f

:: Başlangıç klasöründen belirli kısa yolları silme
del "%APPDATA%\Microsoft\Windows\Start Menu\Programs\Startup\*.lnk" /f

:: Task Scheduler'dan başlangıç görevlerini kaldırma
schtasks /Change /TN "Adobe Acrobat Update Task" /Disable
schtasks /Change /TN "GoogleUpdateTaskMachineUA" /Disable
schtasks /Change /TN "GoogleUpdateTaskMachineCore" /Disable

:: %temp% klasörünü temizleme
echo %temp% klasoru temizleniyor...
del /q /f /s %temp%\*

:: Temp klasörünü temizleme (System Temp)
echo System Temp klasoru temizleniyor...
del /q /f /s C:\Windows\Temp\*

:: Güç planını yüksek performansa ayarlama
echo Guç plani yüksek performans olarak ayarlanıyor...
powercfg /s SCHEME_HIGHPERFORMANCE

:: Bildirimleri kapatma
echo Bildirimler devre disi birakiliyor...
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\Notifications\Settings" /v NOCLOUDBALLOON /t REG_DWORD /d 1 /f
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\Notifications\Settings" /v NODISPLAYNOTIFICATIONS /t REG_DWORD /d 1 /f

:: Bildirim Merkezi'ni kapatma
echo Bildirim Merkezi devre disi birakiliyor...
reg add "HKCU\Software\Policies\Microsoft\Windows\Explorer" /v DisableNotificationCenter /t REG_DWORD /d 1 /f
reg add "HKCU\Software\Policies\Microsoft\Windows\Explorer" /v DisableToastNotifications /t REG_DWORD /d 1 /f

:: C ve D disklerini temizleme (Disk Temizleme Aracı)
echo C ve D diskleri icin disk temizleme baslatiliyor...
cleanmgr /sagerun:1 /d C:
cleanmgr /sagerun:1 /d D:

:: Game Bar'ı devre dışı bırakma
echo Game Bar devre disi birakiliyor...
reg add "HKCU\System\GameConfigStore" /v GameBar_Enabled /t REG_DWORD /d 0 /f
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\GameDVR" /v AppCaptureEnabled /t REG_DWORD /d 0 /f
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\GameDVR" /v GameDVR_Enabled /t REG_DWORD /d 0 /f

:: Oyun Modunu açma (Game Mode)
echo Oyun moduna geciliyor...
reg add "HKCU\Software\Microsoft\GameBar" /v GameModeEnabled /t REG_DWORD /d 1 /f

:: Saydamlık özelliğini kapatma
echo Saydamlik ozelligi devre disi birakiliyor...
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v UseOLEDTaskbarTransparency /t REG_DWORD /d 0 /f
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\Themes\Personalize" /v EnableTransparency /t REG_DWORD /d 0 /f

:: Ekranda mesaj gösterme
echo.
echo ---------------------------------------
echo Hazirlayan: Efe Mansurr(Quant-005)
echo 		26.12.2024
echo Kullandiginiz icin tesekkurler  :)
echo ---------------------------------------
echo.

:: Kullanıcıya yeniden başlatma sorusu soruluyor
echo Yeniden baslatilsin mi? (Evet / Hayir)
echo.

:: Evet ya da Hayır seçeneği için kullanıcıdan yanıt al
set /p userInput= (Evet / Hayir): 

if /i "%userInput%"=="Evet" (
    echo Yeniden baslatma islemi basliyor...
    timeout /t 5 /nobreak >nul
    shutdown /r /f /t 0
) else (
    echo Islem iptal edildi.
    pause
)
 