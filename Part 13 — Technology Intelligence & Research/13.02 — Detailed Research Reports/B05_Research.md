# B05 — Video, audio and animation
2026-11-26 | Decision D / HOLD

Primary sources: Worthy acceptance workbook, RepoMind manual, architecture guide, catalog, B04 master. 147 functions across 12 groups; group mapping only. No execution.

## Evaluations
- WT-006 [FFmpeg](https://github.com/FFmpeg/FFmpeg): Retain. Encoding and deterministic filters; build license varies. Discovery/prior research; fresh audit pending.
- WT-062 [MLT](https://mltframework.org/docs/): Primary backend candidate. Documented multitrack and headless rendering. Primary docs reviewed.
- WT-023 [Kdenlive](https://kdenlive.org/): Reference. Prefer reusable MLT; GUI reference. Discovery/prior research; fresh audit pending.
- WT-022 [OpenTimelineIO](https://github.com/AcademySoftwareFoundation/OpenTimelineIO): Retain candidate. Interchange only; adapters can lose effects. Discovery/prior research; fresh audit pending.
- WT-085 [OpenVideo](https://docs.openvideo.dev/core/00-getting-started): Compare. Command driven browser SDK; iPhone and license unverified. Primary docs reviewed.
- WT-086 [Cutiva](https://github.com/cutiva-dev/cutiva): Defer. Early development; real mobile testing pending. Primary docs reviewed.
- WT-087 [Mediabunny](https://github.com/Vanilagy/mediabunny): Investigate. Browser media handling; verify integration. Discovery/prior research; fresh audit pending.
- WT-012 [OpenMontage](https://github.com/OpenMontageInc/OpenMontage/blob/main/skills/INDEX.md): Selective investigation. Documented production workflows; fork and license review. Primary docs reviewed.
- WT-010 [FFmpeg Skill](https://github.com/kajisho5/ffmpeg-skill): Selective reuse. Compare cstack and OpenMontage overlap. Discovery/prior research; fresh audit pending.
- WT-011 [Stickman Video Director](https://github.com/kaomei/stickman-video-director): Defer. Specialist storytelling; audit pending. Discovery/prior research; fresh audit pending.
- WT-009 [cstack](https://github.com/goodnight000/cstack): Reuse intelligence. RM-0004 existing skills; no duplicate. Discovery/prior research; fresh audit pending.
- WT-088 [Motion Canvas](https://github.com/motion-canvas/motion-canvas): Compare. Code-driven motion; verify editable bridge. Discovery/prior research; fresh audit pending.
- WT-021 [Theatre.js](https://github.com/theatre-js/theatre): Compare. Maintenance and editor integration pending. Discovery/prior research; fresh audit pending.
- WT-020 [Lottie](https://github.com/airbnb/lottie-web): Retain. Playback of supported animations. Discovery/prior research; fresh audit pending.
- WT-024 [Blender](https://github.com/blender/blender): Retain specialist. 3D pipeline; no mandatory installation. Discovery/prior research; fresh audit pending.
- WT-068 [OpenColorIO](https://github.com/AcademySoftwareFoundation/OpenColorIO): Investigate. Color management; renderer consistency. Discovery/prior research; fresh audit pending.
- WT-089 [Wan2.2](https://github.com/Wan-Video/Wan2.2): Primary model candidate. 5B reference CUDA 24GB VRAM; Mac not established. Primary docs reviewed.
- WT-090 [LTX-2](https://github.com/Lightricks/LTX-2/blob/main/LICENSE): Compare. 2.5 synchronized audiovisual generation; community weights. Primary docs reviewed.
- WT-091 [HunyuanVideo 1.5](https://github.com/Tencent-Hunyuan/HunyuanVideo-1.5): Defer. Open weights; license and hardware review. Discovery/prior research; fresh audit pending.
- WT-092 [LongCat-Video](https://github.com/meituan-longcat/LongCat-Video): Investigate. Continuation; primary source review pending. Discovery/prior research; fresh audit pending.
- WT-028 [ComfyUI](https://github.com/Comfy-Org/ComfyUI): Reuse. Optional generation workflow. Discovery/prior research; fresh audit pending.
- WT-025 [Whisper](https://github.com/openai/whisper): Retain model. Use multilingual checkpoint. Discovery/prior research; fresh audit pending.
- WT-063 [whisper.cpp](https://github.com/ggml-org/whisper.cpp): Preferred runtime. Documented Metal/CoreML and iOS; Telugu accuracy untested. Primary docs reviewed.
- WT-057 [libass](https://github.com/libass/libass): Retain. Styled subtitles; Telugu render test. Discovery/prior research; fresh audit pending.
- WT-072 [Piper](https://github.com/OHF-Voice/piper1-gpl): Conditional. Voice availability and terms per checkpoint. Discovery/prior research; fresh audit pending.
- WT-096 [Indic Parler-TTS](https://huggingface.co/ai4bharat/indic-parler-tts): Compare. Telugu voice candidate; primary verification pending. Discovery/prior research; fresh audit pending.
- WT-093 [PySceneDetect](https://github.com/Breakthrough/PySceneDetect): Investigate. Shot boundary detection; not semantic highlights. Discovery/prior research; fresh audit pending.
- WT-094 [RNNoise](https://github.com/xiph/rnnoise): Investigate. Speech denoise; preserve originals. Discovery/prior research; fresh audit pending.
- WT-095 [Demucs](https://github.com/facebookresearch/demucs): Defer. Stem separation; maintenance and quality review. Discovery/prior research; fresh audit pending.
- WT-005 [HarfBuzz](https://github.com/harfbuzz/harfbuzz): Reuse. Telugu shaping; existing identity. Discovery/prior research; fresh audit pending.

## Requirement map
- C04.01: 12 functions; Motion direction and planning: OpenMontage, cstack. Proposed only.
- C04.02: 12 functions; Layer animation: Motion Canvas, Theatre.js, OpenVideo. Proposed only.
- C04.03: 12 functions; Keyframes and motion paths: Motion Canvas, Theatre.js, MLT. Proposed only.
- C04.04: 10 functions; Effects and transitions: MLT, FFmpeg, Motion Canvas. Proposed only.
- C04.05: 11 functions; Preview and motion quality: OpenVideo, MLT. Proposed only.
- C04.06: 9 functions; Animated compositions: OpenPencil, Motion Canvas, Lottie. Proposed only.
- C05.01: 14 functions; Scripts and storyboards: OpenMontage, cstack. Proposed only.
- C05.02: 14 functions; Scene generation: ComfyUI, Wan2.2, LTX-2. Proposed only.
- C05.03: 14 functions; Footage analysis and editing: PySceneDetect, MLT, FFmpeg. Proposed only.
- C05.04: 13 functions; Audio and narration: FFmpeg, Piper, Indic Parler-TTS, RNNoise. Proposed only.
- C05.05: 12 functions; Captions and synchronization: whisper.cpp, libass, HarfBuzz. Proposed only.
- C05.06: 14 functions; Multi-scene video production: MLT, OpenVideo, OpenTimelineIO, FFmpeg. Proposed only.

## PoC
- 30-second Telugu poster-to-reel: Editable layers, locked originals unchanged; approval gate. Not run.
- Browser/backend parity: Same test timeline; cuts within one frame, no missing elements. Not run.
- Telugu captions: Human review conjuncts and transcription; timing within proposed 200 ms. Not run.
- Audio mix: No clipping; agreed loudness target; source tracks retained. Not run.
- Vertical reframe: Subject retained; manual overrides editable. Not run.
- Timeline interchange: Supported cuts and track relations survive round trip; losses disclosed. Not run.
- Mac proxy workflow: Record RAM, render time and iPhone responsiveness. Not run.
- Optional AI clip: Record memory, latency, provenance and approved region; no cloud transfer. Not run.
- Rights and approval: No unapproved voice, music, upload or publishing. Not run.

## Architecture and limitations
Phone preview/approval -> Worthy editable timeline -> MLT/FFmpeg Mac rendering. OTIO interchange; optional OpenVideo preview subject to parity. AI clips optional; no cloud without approval. Preserve Telugu Unicode text, sources, voice and music rights. OpenMontage aliases unresolved; no catalog changes. No automated versioning.
