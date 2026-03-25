@echo on
cd %~dp0
adb uninstall com.stdevnetservice
adb shell mkdir /sdcard/www
adb push www/DEVCONFIG.XML /sdcard/www/
adb push www/SERIAL_NO.txt /sdcard/www/
adb install -r StDevNetService.apk
adb shell am start -n com.stdevnetservice/.Activity.MainActivity
pause