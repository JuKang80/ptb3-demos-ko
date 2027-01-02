# BitsLutStereoDemo — Bits++ LUT 애니메이션 스테레오 데모

> 📘 원문 번역본: [BitsLutStereoDemo — 원문 충실 번역](../../docs-full-ko/PsychHardware/BitsLutStereoDemo.md)

미리 계산한 Texture 기반 영상을 표시하면서 하드웨어 CLUT를 별도로 애니메이션하고, T-Lock 패킷으로 FE-1 셔터 고글을 동기 제어하는 Cambridge Research Systems Bits++ 스테레오 데모 스크립트입니다.

## 자주 쓰는 예시

```matlab
BitsLutStereoDemo;  % Bits++ 장치와 FE-1 고글을 사용한 LUT 애니메이션 스테레오 데모 실행
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(인자 없음)* | 스크립트 형태로 실행되며 별도 입력 인자를 받지 않음 | — |

## 주의할 점

- Cambridge Research Systems의 Bits++ 하드웨어와 FE-1 셔터 고글이 연결돼 있어야 의도한 스테레오 출력이 동작합니다.
- 내부적으로 `Screen('LoadNormalizedGammaTable')`을 사용해 LUT를 갱신하며, 초기 macOS PTB 환경에서 작성된 구형 예제이므로 최신 환경에서는 `PsychImaging` 기반 `BitsPlusPlus` 설정을 함께 검토합니다.

---
<sub>출처: [psychtoolbox.org/docs/BitsLutStereoDemo](https://psychtoolbox.org/docs/BitsLutStereoDemo) · 확인: 2026-12-24 · 관련: [BitsPlusMovieDemo](BitsPlusMovieDemo.md), [BitsPlusSetClut](BitsPlusSetClut.md), [BitsPlusPlus](../PsychGLImageProcessing/BitsPlusPlus.md)</sub>
