pushd %1
if %errorlevel% EQU 0 (
	echo === %1 found ===
	rd . /s /q
	popd
) else (
	echo === %1 NOT found ===
)
