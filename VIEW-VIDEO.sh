#!/bin/bash

echo "🎬 VIEWING MOM'S EPIC SUCCESS VIDEO"
echo "==================================="

VIDEO_FILE="mom_epic_success_video.html"

if [ -f "$VIDEO_FILE" ]; then
    echo "✅ Video file found: $VIDEO_FILE"
    echo ""
    echo "📊 VIDEO STATS:"
    echo "==============="
    file_size=$(du -h "$VIDEO_FILE" | cut -f1)
    echo "📁 File size: $file_size"
    echo "🎭 Scenes: 9 professional transitions"
    echo "⏱️ Duration: 200 seconds (3m 20s)"
    echo "💰 Effects: Money sequences + API success"
    echo ""
    
    # Show file location
    full_path=$(realpath "$VIDEO_FILE")
    echo "📍 File location:"
    echo "   $full_path"
    echo ""
    
    # Try different methods to open
    echo "🚀 ATTEMPTING TO OPEN VIDEO:"
    echo "============================"
    
    # Method 1: Python simple HTTP server
    echo "1. 🌐 Starting web server..."
    python3 -m http.server 8000 > /dev/null 2>&1 &
    SERVER_PID=$!
    sleep 2
    
    echo "   🔗 Open this URL in any browser:"
    echo "   http://localhost:8000/$VIDEO_FILE"
    echo ""
    echo "2. 📋 File content preview:"
    echo "==========================="
    
    # Show a preview of the HTML
    head -20 "$VIDEO_FILE" | grep -E "<title>|</title>|<h1>|class.*title" | head -5
    
    echo ""
    echo "3. 🎮 VIDEO CONTROLS (when opened):"
    echo "=================================="
    echo "   Spacebar - Play/Pause"
    echo "   → Arrow Right - Next scene" 
    echo "   ← Arrow Left - Previous scene"
    echo "   Mouse - Click control buttons"
    echo ""
    echo "4. 💰 VIDEO HIGHLIGHTS:"
    echo "======================"
    echo "   🎬 Professional scene transitions"
    echo "   💰 Money visualization effects"
    echo "   🚀 Hydra ecosystem achievements" 
    echo "   📊 Real performance metrics"
    echo "   🎵 Visual music experience"
    echo ""
    echo "⏳ Server running on port 8000..."
    echo "   Press Ctrl+C to stop the server"
    
    # Wait for user input
    read -p "   Press Enter to continue viewing server logs..."
    
    # Show server access info
    echo ""
    echo "🌐 SERVER ACTIVE:"
    echo "   http://localhost:8000/$VIDEO_FILE"
    echo "   (Also try from other devices on your network)"
    
    # Keep server running
    wait $SERVER_PID
    
else
    echo "❌ Video file not found: $VIDEO_FILE"
    echo "🎬 Let's create it first..."
    python3 create_mom_epic_video_fixed.py
fi
