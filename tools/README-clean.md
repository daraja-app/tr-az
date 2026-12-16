# Voice cleanup, approved variant 2 ("medium")

Use for human voice recordings of the meanings of the Quran.

1. Convert to mono 48 kHz.
2. DeepFilterNet3 noise removal, limited to 15 dB (`atten_lim_db=15`), so the voice keeps its natural sound.
3. ffmpeg chain: high-pass 70 Hz; -2.5 dB at 320 Hz (mud); +2 dB at 3.2 kHz (clarity); +1.5 dB shelf from 9 kHz (air); de-esser 0.4; compressor 2.5:1 at -22 dB; loudness -16 LUFS, true peak -1.5 dB.
4. MP3 44.1 kHz, 192 kbps.

Run: `tools/clean_sredne.sh input.m4a output.mp3` (setup steps are in the script header).
