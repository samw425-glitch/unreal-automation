#!/usr/bin/env python3
import argparse
import os
import json
import sys

class ClipGenerator:
    def __init__(self):
        self.presets = {
            "money_counting": {"assets": ["money", "hand"], "duration": 7, "style": "cinematic"},
            "coin_waterfall": {"assets": ["coins", "particles"], "duration": 10, "style": "fantasy"},
            "digital_rain": {"assets": ["code", "glow"], "duration": 8, "style": "cyberpunk"},
            "crystal_growth": {"assets": ["crystal", "light"], "duration": 12, "style": "magical"},
            "smoke_trails": {"assets": ["smoke", "emitter"], "duration": 6, "style": "abstract"},
            "liquid_metal": {"assets": ["metal", "fluid"], "duration": 9, "style": "scifi"}
        }
    
    def generate(self, clip_type, duration=7, style="cinematic"):
        if clip_type not in self.presets:
            print(f"❌ Unknown clip type: {clip_type}")
            print(f"✅ Available: {list(self.presets.keys())}")
            return False
        
        preset = self.presets[clip_type]
        print(f"🎬 Generating {clip_type} clip...")
        print(f"⏱️  Duration: {duration}s")
        print(f"🎨 Style: {style}")
        
        # FIXED PATHS - use absolute paths from script location
        script_dir = os.path.dirname(os.path.abspath(__file__))
        sequences_dir = os.path.join(script_dir, "sequences")
        outputs_dir = os.path.join(script_dir, "outputs")
        
        os.makedirs(sequences_dir, exist_ok=True)
        os.makedirs(outputs_dir, exist_ok=True)
        
        # Create sequence file
        sequence_data = {
            "clip_type": clip_type,
            "duration": duration,
            "style": style,
            "assets": preset["assets"],
            "output_path": f"{outputs_dir}/{clip_type}_{duration}s.mp4"
        }
        
        sequence_file = os.path.join(sequences_dir, f"{clip_type}_sequence.json")
        with open(sequence_file, "w") as f:
            json.dump(sequence_data, f, indent=2)
        
        print(f"✅ Sequence created: {sequence_file}")
        print(f"🎥 Output will be: {outputs_dir}/{clip_type}_{duration}s.mp4")
        return True

def main():
    parser = argparse.ArgumentParser(description="🎮 UE5 Clip Generator")
    parser.add_argument('clip_type', nargs='?', help='Type of clip to generate')
    parser.add_argument('--duration', type=int, default=7, help='Duration in seconds')
    parser.add_argument('--style', default='cinematic', help='Visual style')
    parser.add_argument('--list', action='store_true', help='List available clips')
    
    args = parser.parse_args()
    
    generator = ClipGenerator()
    
    if args.list:
        print("🎬 AVAILABLE CLIP TYPES:")
        for clip in generator.presets:
            print(f"  {clip:15} - {generator.presets[clip]['duration']}s - {generator.presets[clip]['style']}")
        return
    
    if not args.clip_type:
        print("❌ Please specify a clip type or use --list")
        print("✅ Usage: python clip_generator.py money_counting --duration 7")
        print("✅ Or: python clip_generator.py --list")
        return
    
    generator.generate(args.clip_type, args.duration, args.style)

if __name__ == "__main__":
    main()
