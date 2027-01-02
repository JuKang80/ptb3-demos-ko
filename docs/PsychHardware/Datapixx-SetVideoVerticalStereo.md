# Datapixx('SetVideoVerticalStereo') — 주사율 2배 좌·우 눈 수직 스테레오 설정

> 📘 원문 번역본: [Datapixx('SetVideoVerticalStereo') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Datapixx-SetVideoVerticalStereo.md)

상·하로 배치된 좌·우 눈 프레임 사이에 수직 동기를 삽입해 주사율(refresh rate)을 2배로 높이고 VESA 스테레오 고글을 자동 구동합니다.

## 자주 쓰는 예시

```matlab
Datapixx('SetVideoVerticalStereo', 1);   % 0=NO_STEREO, 1=STEREO, 2=AUTO
Datapixx('RegWrRd');
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `mode` | 수직 스테레오 모드(`0`=NO_STEREO 일반 동작, `1`=STEREO 주사율 2배 및 고글 구동, `2`=AUTO 세로 해상도가 가로보다 클 때 자동 STEREO) | 필수(장치 기본 `2`) |

## 주의할 점

- 위쪽에 왼쪽 눈, 아래쪽에 오른쪽 눈 이미지를 담은 단일 프레임을 입력하면 Datapixx가 중간에 수직 동기 신호를 넣어 두 눈 이미지를 2배 주사율로 교대 표시하며 VESA mini-DIN-3 포트를 자동 구동합니다.
- 픽셀 간격을 일정하게 유지하려면 세로로 긴 프레임 버퍼를 지정합니다(예: 60Hz `800×1243` 버퍼에 가운데 43줄 수직 동기/블랭크를 넣어 좌·우 각 `800×600`을 120Hz로 출력).
- 사용자 정의 DVI 해상도는 OS에 따라 macOS의 SwitchResX, Windows의 PowerStrip, Linux 비디오 드라이버의 mode lines 등을 활용해 설정할 수 있습니다.

---
<sub>출처: [psychtoolbox.org/docs/Datapixx-SetVideoVerticalStereo](https://psychtoolbox.org/docs/Datapixx-SetVideoVerticalStereo) · 확인: 2026-12-23 · 관련: [Datapixx](Datapixx.md), [Datapixx('SetVideoMode')](Datapixx-SetVideoMode.md), [Datapixx('GetVideoStatus')](Datapixx-GetVideoStatus.md)</sub>
