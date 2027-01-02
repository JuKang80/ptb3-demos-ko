# Datapixx('SetVideoStereoVesaWaveform') — VESA 3D 커넥터 파형 설정

> 📘 원문 번역본: [Datapixx('SetVideoStereoVesaWaveform') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Datapixx-SetVideoStereoVesaWaveform.md)

DATAPixx VESA 3D 커넥터에서 3D 고글 이미터로 내보낼 구동 파형 종류를 선택합니다.

## 자주 쓰는 예시

```matlab
Datapixx('SetVideoStereoVesaWaveform', 2);   % NVIDIA 3D 고글용 3DPixx IR 이미터
Datapixx('RegWrRd');
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `waveform` | VESA 3D 파형(`0`=타사 이미터용 좌/우 구형파, `1`=CrystalEyes용 3DPixx IR, `2`=NVIDIA용 3DPixx IR, `3`=ACTIVE NVIDIA용 PROPixx + PROPixx CTRL) | 필수 |

## 주의할 점

- 사용하는 3D 고글과 IR 이미터 조합에 맞는 파형 번호를 선택해야 셔터가 정상 동기화됩니다.
- 전체 스테레오 구성 예시는 `DatapixxImagingStereoDemo.m`을 참고합니다.

---
<sub>출처: [psychtoolbox.org/docs/Datapixx-SetVideoStereoVesaWaveform](https://psychtoolbox.org/docs/Datapixx-SetVideoStereoVesaWaveform) · 확인: 2026-12-23 · 관련: [Datapixx](Datapixx.md), [Datapixx('EnableVideoStereoBlueline')](Datapixx-EnableVideoStereoBlueline.md)</sub>
