@ECHO OFF
REM Builds archive2webp.exe. Build mozjpeg, libwebp, libiqa and libsmallfry first.
CALL "C:\Program Files\Microsoft Visual Studio\2022\Enterprise\VC\Auxiliary\Build\vcvarsall.bat" x64
nmake /NOLOGO -f Makefile.w32
