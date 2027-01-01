# BitsPlusPlus — CRS Bits++/Bits# 14비트 고정밀 출력 인터페이스

> 📘 원문 번역본: [BitsPlusPlus — 원문 충실 번역](../../docs-full-ko/PsychGLImageProcessing/BitsPlusPlus.md)

Cambridge Research Systems(CRS)의 Bits++ 및 Bits# 장치와 연동해 아날로그 디스플레이에 14비트 정밀도의 자극 출력, T-Lock DIO 제어, Bits# USB 직렬 통신을 수행하는 인터페이스 함수입니다.

## 자주 쓰는 예시

```matlab
% Bits++ / Mono++ / Color++ 모드로 창 열기 (Screen('OpenWindow') 대체)
[win, winRect] = BitsPlusPlus('OpenWindowBits++', screenid);
[win, winRect] = BitsPlusPlus('OpenWindowMono++', screenid);
% Bits# USB 직렬 연결 열기 및 닫기
[handle, portHandle] = BitsPlusPlus('OpenBits#');
BitsPlusPlus('Close', handle);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `cmd` | 실행할 하위 명령 (`'OpenWindowBits++'`, `'OpenWindowMono++'`, `'OpenWindowMono++WithOverlay'`, `'OpenWindowColor++'`, `'GetOverlayWindow'`, `'SetColorConversionMode'`, `'GetColorConversionMode'`, `'LoadIdentityClut'`, `'DIOCommand'`, `'DIOCommandReset'`, `'UseFE1StereoGoggles'`, `'SetDualDevices'`, `'OpenBits#'`, `'Close'`, `'ResetOnWindowClose'`, `'CheckGPUSanity'`, `'GetVideoLine'`, `'SwitchToBits++'`/`'SwitchToMono++'`/`'SwitchToColor++'`/`'SwitchToStatusScreen'`, `'MassStorageMode'`) | 생략 불가 |
| `arg1`, `arg2`, `...` | 선택한 하위 명령별 인자 (창 핸들 `window`, `screenid`, `mode`, `portSpec`, DIO `repetitions`·`mask`·`data`·`command` 등) | 하위 명령별 기본값 |

## 주의할 점

- `Mono++`와 `Color++` 모드는 기본적으로 32비트 부동소수점 프레임버퍼와 `0.0–1.0` 색상 범위를 사용하며 그래픽카드·Bits++ 하드웨어 감마 테이블을 항등 맵으로 고정하므로, 감마·색 보정은 [PsychColorCorrection](PsychColorCorrection.md)을 사용합니다.
- `Color++` 모드 사용 전에는 `BitsPlusPlus('SetColorConversionMode', mode)`를 반드시 먼저 호출해야 합니다.
- `Bits#` 전용 명령을 쓰기 전에는 `BitsPlusPlus('OpenBits#' [, portSpec])`로 직렬 연결을 먼저 열어야 하며, `MassStorageMode`로 전환하면 전원을 껐다 켜야 다시 연결됩니다.

---
<sub>출처: [psychtoolbox.org/docs/BitsPlusPlus](https://psychtoolbox.org/docs/BitsPlusPlus) · 확인: 2026-12-26 · 관련: [PsychColorCorrection](PsychColorCorrection.md), [PsychImaging](../PsychImaging.md), [BitsPlusDemos](../PsychDemos/BitsPlusDemos.md)</sub>
