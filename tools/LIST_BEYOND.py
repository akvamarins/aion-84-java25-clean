#!/usr/bin/env python3
import pathlib, subprocess, os, shutil
root = pathlib.Path.home() / "Documents"
beyond = root / "Aion84-Java21-Beyond"
print("Checking beyond exists:", beyond.exists())
# Use shell ls
subprocess.run(["ls", "-la", str(root)], check=False)
subprocess.run(["ls", "-la", str(beyond)], check=False)
