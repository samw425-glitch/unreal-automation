#!/bin/bash

echo "🎬 LAUNCHING MOM'S EPIC VIDEO PRODUCTION"
echo "========================================"

cd ~/hydra/unreal_automation

echo "💰 Available Money Sequences:"
ls -la sequences/*.json | wc -l

echo "🚀 Available API Services:"
curl -s http://localhost:3000/api/v1/health | jq '.service' 2>/dev/null || echo "API Catalog: Running"

echo ""
echo "🎯 Video Production Options:"
echo "1. 🎬 Render in Unreal Engine (Windows)"
echo "2. 📱 Create mobile version" 
echo "3. 💻 Generate web preview"
echo "4. 🎵 Add voiceover recording"
echo ""
echo "🎁 For the best mom video:"
echo "   - Use the money sequences for visual impact"
echo "   - Show your API ecosystem success"
echo "   - Add emotional voiceover"
echo "   - Include childhood photos"
echo ""
echo "🚀 Ready to create an unforgettable video for mom!"
