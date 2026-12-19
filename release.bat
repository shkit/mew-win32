if "%1" == "" (
	echo Usage: release.bat DIRVER ARCVER
	goto END
)
if "%2" == "" (
	echo Usage: release.bat DIRVER ARCVER
	goto END
)

set DIRVER=mew-%1
set ARCVER=%2

rmdir /s /q %DIRVER%
mkdir %DIRVER%
git archive HEAD | tar -xf - -C %DIRVER%
cp bin/instsrc/mew.exe %DIRVER%
cp bin/*.exe %DIRVER%/bin

zip -9r MEW%ARCVER%.ZIP %DIRVER%
sha1sum MEW%ARCVER%.ZIP > MEW%ARCVER%.ZIP.sha1

:END
