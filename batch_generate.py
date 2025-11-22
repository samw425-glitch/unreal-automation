#!/usr/bin/env python3
import subprocess
import time

clips_to_generate = [
    {"type": "money_counting", "duration": 7, "style": "cinematic"},
    {"type": "coin_waterfall", "duration": 10, "style": "fantasy"},
    {"type": "digital_rain", "duration": 8, "style": "cyberpunk"},
    {"type": "crystal_growth", "duration": 12, "style": "magical"},
    {"type": "smoke_trails", "duration": 6, "style": "abstract"},
    {"type": "liquid_metal", "duration": 9, "style": "scifi"}
]

print("🎬 BATCH GENERATING ALL CLIPS...")
print("=================================")

for clip in clips_to_generate:
    print(f"\n🎯 Generating: {clip['type']}")
    cmd = [
        "python3", "clip_generator.py", 
        clip["type"],
        "--duration", str(clip["duration"]),
        "--style", clip["style"]
    ]
    
    subprocess.run(cmd)
    time.sleep(1)

print("\n✅ BATCH GENERATION COMPLETE!")
print("📁 Check unreal_automation/sequences/ for all sequence files")
