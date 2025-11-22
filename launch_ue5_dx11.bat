@echo off
echo 🎬 Launching UE5.7 with DX11 (Intel Graphics Fix)
echo ================================================

set UE5_PATH="C:\Program Files\Epic Games\UE_5.7\Engine\Binaries\Win64\UnrealEditor.exe"
set PROJECT_PATH="\\wsl.localhost\Ubuntu\home\affiliate\hydra\unreal_automation\Cinematic_Clip_Generator.uproject"

echo Using DX11 to avoid Intel D3D12 issues...
%UE5_PATH% %PROJECT_PATH% -dx11 -d3d12debug

echo.
echo If issues persist:
echo 1. Update Intel Graphics Driver
echo 2. Or use: %UE5_PATH% %PROJECT_PATH% -vulkan
