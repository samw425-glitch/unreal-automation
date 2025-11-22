#!/usr/bin/env python3
import json
import os
import subprocess
import sys

class UE5CrossPlatform:
    def __init__(self):
        print("🌉 LINUX-TO-WINDOWS UE5 BRIDGE")
        print("==============================")
        
    def detect_ue5_windows(self):
        """Detect UE5 on Windows from Linux"""
        windows_paths = [
            "/mnt/c/Program Files/Epic Games/UE_5.7/Engine/Binaries/Win64/UnrealEditor.exe",
            "/mnt/c/Program Files/Epic Games/UE_5.3/Engine/Binaries/Win64/UnrealEditor.exe"
        ]
        
        for path in windows_paths:
            if os.path.exists(path):
                print(f"✅ Found UE5 at: {path}")
                return path
        return None
    
    def launch_ue5_project(self, sequence_file):
        """Launch UE5 project with sequence"""
        ue5_path = self.detect_ue5_windows()
        
        if not ue5_path:
            print("❌ UE5 not found on Windows")
            return False
        
        # Load sequence data
        with open(sequence_file, 'r') as f:
            sequence = json.load(f)
        
        print(f"🎬 Loading sequence: {sequence['clip_type']}")
        print(f"⏱️  Duration: {sequence['duration']}s")
        print(f"🎨 Style: {sequence['style']}")
        
        # Convert Linux path to Windows path for UE5
        project_path_linux = os.path.abspath("Cinematic_Clip_Generator.uproject")
        project_path_windows = f"C:{project_path_linux.replace('/mnt/c/', '/').replace('/', '\\\\')}"
        
        print(f"🚀 Launching UE5 with project: {project_path_windows}")
        
        # Launch UE5 from WSL/Linux
        try:
            # For WSL to Windows
            subprocess.run([
                "cmd.exe", "/c", "start", "", f'"{ue5_path}"', f'"{project_path_windows}"'
            ])
            print("✅ UE5 launched successfully!")
            return True
        except Exception as e:
            print(f"❌ Failed to launch UE5: {e}")
            return False

# Main execution
if __name__ == "__main__":
    connector = UE5CrossPlatform()
    
    # Process all sequences
    sequences_dir = "sequences"
    if os.path.exists(sequences_dir):
        for seq_file in os.listdir(sequences_dir):
            if seq_file.endswith("_sequence.json"):
                full_path = os.path.join(sequences_dir, seq_file)
                print(f"\n--- Processing {seq_file} ---")
                connector.launch_ue5_project(full_path)
