#!/bin/bash
cd anaEnv
rm -rf output/*
source .venv/bin/activate
python blutter/blutter.py input output
zipName=$(for i in $(seq -w 0 99); do [[ ! -e "output_$i.zip" ]] && { echo "output_$i.zip"; break; }; done)
zip -r $zipName output
cd ..
