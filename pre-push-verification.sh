#!/bin/bash

echo "=== 🔍 PRE-PUSH VERIFICATION CHECK ==="
echo ""

# 1. Check if all 8 services are actually enhanced
echo "1. ✅ VERIFYING ALL 8 SERVICES ARE ENHANCED..."
ENHANCED_COUNT=0
SERVICES=(
    "3008:API Service"
    "3005:Backlinking Service" 
    "4000:Click Tracker"
    "3002:Indexing Service"
    "3006:UTM Service"
    "3004:Uploader Service"
    "3003:Website Service"
    "3007:Worker Service"
)

for service in "${SERVICES[@]}"; do
    port=$(echo "$service" | cut -d: -f1)
    name=$(echo "$service" | cut -d: -f2)
    
    echo -n "   $name ($port): "
    if curl -s -f "http://localhost:$port/api/v1/health" > /dev/null; then
        echo "✅ ENHANCED"
        ((ENHANCED_COUNT++))
    else
        echo "❌ NOT ENHANCED"
    fi
done

echo ""
echo "📊 Enhanced Services: $ENHANCED_COUNT/8"

# 2. Verify enhancement scripts exist
echo ""
echo "2. 📁 VERIFYING ENHANCEMENT SCRIPTS..."
ENHANCE_SCRIPTS=0
for port in 3008 3005 4000 3002 3006 3004 3003 3007; do
    if [ -f "enhance_${port}.sh" ]; then
        echo "   ✅ enhance_${port}.sh exists"
        ((ENHANCE_SCRIPTS++))
    else
        echo "   ❌ enhance_${port}.sh missing"
    fi
done

# 3. Check key infrastructure files
echo ""
echo "3. 🏗️ VERIFYING INFRASTRUCTURE FILES..."
ESSENTIAL_FILES=(
    "check_enhancement_status.sh"
    "alphabetical-status.sh" 
    "progress-tracker.sh"
    "master-enhancement.sh"
    "enhance_all_services.sh"
    "docker-compose.yml"
    "Dockerfile"
    "package.json"
)

for file in "${ESSENTIAL_FILES[@]}"; do
    if [ -f "$file" ]; then
        echo "   ✅ $file exists"
    else
        echo "   ❌ $file missing"
    fi
done

# 4. Verify UE5 automation files
echo ""
echo "4. 🎬 VERIFYING UE5 AUTOMATION..."
UE5_FILES=(
    "unreal_automation/ue5_cross_platform.py"
    "unreal_automation/ue5_connector.py"
    "unreal_automation/prepare_ue5_assets.py"
    "unreal_automation/launch_ue5_dx11.bat"
)

for file in "${UE5_FILES[@]}"; do
    if [ -f "$file" ]; then
        echo "   ✅ $file exists"
    else
        echo "   ❌ $file missing"
    fi
done

# 5. Check service directories
echo ""
echo "5. 📁 VERIFYING SERVICE DIRECTORIES..."
SERVICE_DIRS=(
    "services/api-gateway"
    "services/tracker"
    "services/redirector"
    "services/orchestrator"
    "services/worker"
    "services/writer"
    "services/renderer"
    "services/auth"
)

for dir in "${SERVICE_DIRS[@]}"; do
    if [ -d "$dir" ]; then
        echo "   ✅ $dir exists"
        # Check if it has main files
        if [ -f "$dir/index.js" ] || [ -f "$dir/app.js" ] || [ -f "$dir/server.js" ]; then
            echo "      📄 Has main service file"
        fi
    else
        echo "   ❌ $dir missing"
    fi
done

# 6. Final summary
echo ""
echo "=== 📊 VERIFICATION SUMMARY ==="
echo "Enhanced Services: $ENHANCED_COUNT/8"
echo "Enhancement Scripts: $ENHANCE_SCRIPTS/8"
echo ""

if [ $ENHANCED_COUNT -eq 8 ] && [ $ENHANCE_SCRIPTS -eq 8 ]; then
    echo "🎉 ALL SYSTEMS GO! Ready to push complete Hydra ecosystem."
else
    echo "⚠️  Some items need attention before pushing."
    echo "   Missing enhancements: $((8 - ENHANCED_COUNT))"
    echo "   Missing scripts: $((8 - ENHANCE_SCRIPTS))"
fi
