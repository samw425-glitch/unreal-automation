#!/bin/bash
echo "🖥️ SYSTEM ANALYSIS:"
echo "=================="

# Check if we're in WSL
if grep -q Microsoft /proc/version 2>/dev/null; then
    echo "✅ WSL (Windows Subsystem for Linux) DETECTED"
    echo "💡 You can access Windows paths from /mnt/c/"
    
    # Test Windows UE5 path
    if [[ -f "/mnt/c/Program Files/Epic Games/UE_5.7/Engine/Binaries/Win64/UnrealEditor.exe" ]]; then
        echo "🎉 UE5.7 FOUND IN WINDOWS!"
        echo "📍 Path: C:\Program Files\Epic Games\UE_5.7"
    else
        echo "❌ UE5.7 not found in Windows"
    fi
    
else
    echo "✅ NATIVE LINUX DETECTED"
    echo "💡 UE5 should be in ~/UnrealEngine or similar"
fi

echo ""
echo "📋 RECOMMENDATION:"
if [[ -f "/mnt/c/Program Files/Epic Games/UE_5.7/Engine/Binaries/Win64/UnrealEditor.exe" ]]; then
    echo "🎯 Use Windows UE5.7 - it's installed and ready!"
else
    echo "🎯 Install UE5.7 on Linux or use Windows version"
fi
