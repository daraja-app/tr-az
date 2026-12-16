#!/bin/bash
# Approved by the user (16.12.2026): variant 2 «средне». Usage: clean_sredne.sh in.m4a out.mp3
# Setup once: pip install deepfilternet; pip install "numpy>=2.1";
#  sed -i 's/^from torchaudio.backend.common import AudioMetaData/AudioMetaData = object/' /usr/local/lib/python3.13/site-packages/df/io.py
#  curl -sL -o df3.zip https://raw.githubusercontent.com/Rikorose/DeepFilterNet/main/models/DeepFilterNet3.zip && unzip -o df3.zip -d ~/.cache/DeepFilterNet
set -e; T=$(mktemp -d)
ffmpeg -v error -y -i "$1" -ac 1 -ar 48000 $T/m48.wav
python3 - "$T" <<'PY'
import sys,soundfile as sf,torch
from df.enhance import init_df,enhance
m,st,_=init_df();a,sr=sf.read(sys.argv[1]+'/m48.wav',dtype='float32')
sf.write(sys.argv[1]+'/df15.wav',enhance(m,st,torch.from_numpy(a)[None],atten_lim_db=15)[0].numpy(),sr)
PY
ffmpeg -v error -y -i $T/df15.wav -af "highpass=f=70,equalizer=f=320:t=q:w=1.2:g=-2.5,equalizer=f=3200:t=q:w=1.5:g=2,highshelf=f=9000:g=1.5,deesser=i=0.4,acompressor=threshold=-22dB:ratio=2.5:attack=8:release=120:makeup=2,loudnorm=I=-16:TP=-1.5:LRA=7" -ar 44100 -c:a libmp3lame -b:a 192k "$2"
rm -rf $T
