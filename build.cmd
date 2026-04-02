@echo off
setlocal EnableExtensions

set "PS_ARGS="

:collect
if "%~1"=="" goto :run

if /I "%~1"=="-help" goto :help
if /I "%~1"=="--help" goto :help
if /I "%~1"=="-h" goto :help
if /I "%~1"=="help" goto :help
if "%~1"=="--" (
	shift
	goto :passthrough
)

if /I "%~1"=="-clean" (
	set "PS_ARGS=%PS_ARGS% -Clean"
	shift
	goto :collect
)
if /I "%~1"=="clean" (
	set "PS_ARGS=%PS_ARGS% -Clean"
	shift
	goto :collect
)

if /I "%~1"=="-symbols" (
	set "PS_ARGS=%PS_ARGS% -Symbols"
	shift
	goto :collect
)

if /I "%~1"=="-verbose" (
	set "PS_ARGS=%PS_ARGS% -BuildVerbose"
	shift
	goto :collect
)

if /I "%~1"=="-nosummary" (
	set "PS_ARGS=%PS_ARGS% -NoSummary"
	shift
	goto :collect
)

if /I "%~1"=="-nocolor" (
	set "PS_ARGS=%PS_ARGS% -NoColor"
	shift
	goto :collect
)

if /I "%~1"=="-nocleanup" (
	set "PS_ARGS=%PS_ARGS% -NoCleanup"
	shift
	goto :collect
)

if /I "%~1"=="-skipbuild" (
	set "PS_ARGS=%PS_ARGS% -SkipBuild"
	shift
	goto :collect
)

if /I "%~1"=="-skiprelease" (
	set "PS_ARGS=%PS_ARGS% -SkipRelease"
	shift
	goto :collect
)

if /I "%~1"=="-qt" (
	if "%~2"=="" (
		echo ERROR: -qt requires a path value
		exit /b 2
	)
	set "PS_ARGS=%PS_ARGS% -Qt "%~2""
	shift
	shift
	goto :collect
)

if /I "%~1"=="-vcvars" (
	if "%~2"=="" (
		echo ERROR: -vcvars requires a path value
		exit /b 2
	)
	set "PS_ARGS=%PS_ARGS% -VcVars "%~2""
	shift
	shift
	goto :collect
)

if /I "%~1"=="-logdir" (
	if "%~2"=="" (
		echo ERROR: -logdir requires a path value
		exit /b 2
	)
	set "PS_ARGS=%PS_ARGS% -LogDir "%~2""
	shift
	shift
	goto :collect
)

if /I "%~1"=="-tilezedlog" (
	if "%~2"=="" (
		echo ERROR: -tilezedlog requires a path value
		exit /b 2
	)
	set "PS_ARGS=%PS_ARGS% -TileZedLog "%~2""
	shift
	shift
	goto :collect
)

if /I "%~1"=="-worldedlog" (
	if "%~2"=="" (
		echo ERROR: -worldedlog requires a path value
		exit /b 2
	)
	set "PS_ARGS=%PS_ARGS% -WorldEdLog "%~2""
	shift
	shift
	goto :collect
)

if /I "%~1"=="-tilezedpath" (
	if "%~2"=="" (
		echo ERROR: -tilezedpath requires a path value
		exit /b 2
	)
	set "PS_ARGS=%PS_ARGS% -TileZedPath "%~2""
	shift
	shift
	goto :collect
)

if /I "%~1"=="-worldedpath" (
	if "%~2"=="" (
		echo ERROR: -worldedpath requires a path value
		exit /b 2
	)
	set "PS_ARGS=%PS_ARGS% -WorldEdPath "%~2""
	shift
	shift
	goto :collect
)

set "PS_ARGS=%PS_ARGS% "%~1""

shift
goto :collect

:passthrough
if "%~1"=="" goto :run
set "PS_ARGS=%PS_ARGS% "%~1""
shift
goto :passthrough

:run
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0build.ps1" %PS_ARGS%
exit /b %ERRORLEVEL%

:help
echo Usage:
echo   build.cmd [options] [-- submodule-build-args]
echo.
echo Canonical options ^(lowercase^):
echo   -clean                 Full rebuild in both submodules
echo   -symbols               Keep .pdb files
echo   -verbose               Show long compile commands from submodule wrappers
echo   -nosummary             Hide wrapper warning/error summary line
echo   -nocolor               Disable colored wrapper output
echo   -nocleanup             Keep intermediate files in submodule build outputs
echo   -qt ^<path^>             Override Qt kit path ^(absolute^)
echo   -vcvars ^<path^>         Override vcvarsall.bat path ^(absolute^)
echo   -logdir ^<path^>         Write tilezed/worlded logs in one folder
echo   -tilezedlog ^<path^>     Override TileZed log file path
echo   -worldedlog ^<path^>     Override WorldEd log file path
echo   -tilezedpath ^<path^>    Custom TileZed output path
echo   -worldedpath ^<path^>    Custom WorldEd output path
echo   -skipbuild             Skip compile phase; run release copy only
echo   -skiprelease           Build only; skip release folder staging
echo   -help                  Show this help
echo.
echo Notes:
echo   Any unknown args are forwarded to both submodule build.cmd scripts.
echo   Use -- to explicitly begin pass-through args.
exit /b 0
