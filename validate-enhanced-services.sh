#!/bin/bash

echo "=== 🧪 VALIDATING ENHANCED SERVICES ==="
echo ""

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

ALL_VALID=true

for service in "${SERVICES[@]}"; do
    port=$(echo "$service" | cut -d: -f1)
    name=$(echo "$service" | cut -d: -f2)
    
    echo "🔍 Testing $name (:$port)..."
    
    # Test basic connectivity
    if ! curl -s --connect-timeout 3 "http://localhost:$port" > /dev/null; then
        echo "   ❌ Service not responding"
        ALL_VALID=false
        continue
    fi
    
    # Test API endpoints
    ENDPOINTS=("/api/v1/health" "/docs" "/debug" "/endpoints")
    for endpoint in "${ENDPOINTS[@]}"; do
        if curl -s -f "http://localhost:$port$endpoint" > /dev/null; then
            echo "   ✅ $endpoint - WORKING"
        else
            echo "   ❌ $endpoint - FAILED"
            ALL_VALID=false
        fi
    done
    echo ""
done

if $ALL_VALID; then
    echo "🎉 ALL SERVICES VALIDATED SUCCESSFULLY!"
else
    echo "⚠️  Some services need attention before pushing."
fi
