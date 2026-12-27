@echo off
setlocal

if "%~1"=="" (
    echo Usage: build.bat ^<target^> [Flutter build options]
    echo Example: build.bat apk --release
    exit /b 2
)

set "APP_DIR=%~dp0flutter_application_1"
if not exist "%APP_DIR%\api_config.json" (
    echo Missing flutter_application_1\api_config.json.
    echo Copy api_config.example.json to api_config.json and add your WORKOUTX_KEY.
    exit /b 1
)

pushd "%APP_DIR%"
call flutter build %* --dart-define-from-file=api_config.json
set "EXIT_CODE=%ERRORLEVEL%"
popd

exit /b %EXIT_CODE%
