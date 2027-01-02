# PsychVideoSwitcher — VideoSwitcher 최대 16비트 휘도 감쇠기 제어

> 📘 원문 번역본: [PsychVideoSwitcher — 원문 충실 번역](../../docs-full-ko/PsychGLImageProcessing/PsychVideoSwitcher.md)

Xiangrui Li 등의 VideoSwitcher 비디오 감쇠기 장치를 제어해 최대 16비트 정밀도 휘도 출력, RGB/휘도 모드 전환, 녹색 채널 TTL 트리거 출력, 보정 LUT 변환을 수행합니다.

## 자주 쓰는 예시

```matlab
% 1) 고정밀 휘도 모드로 전환 및 설정 조회
PsychVideoSwitcher('SwitchMode', screenid, 1);
[btrr, lut] = PsychVideoSwitcher('GetDefaultConfig', win);
% 2) 특정 스캔라인에서 100us TTL 트리거 1회 출력 예약
PsychVideoSwitcher('SetTrigger', win, 10, 1);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `command` | 하위 명령 (`'SwitchMode'`, `'SetTrigger'`, `'SetBackgroundLuminanceHint'`, `'MapLuminanceToRGB'`, `'MapLuminanceToRGBCalibrated'`, `'GetDefaultConfig'`) | 생략 불가 |
| `screenIdx` / `win` | 대상 디스플레이 번호(`'SwitchMode'`) 또는 온스크린 창 핸들(`'SetTrigger'`, `'SetBackgroundLuminanceHint'`, `'GetDefaultConfig'`) | 생략 불가 |
| `enableLuminanceMode`, `VideoSwitcherIsABox` | PCI 카드용 모드(`0`: RGB, `1`: 휘도) 및 장치 형태(`1`: 외장 박스, `0`: PCI 카드) | 설정 파일 또는 외장 박스 기본 |
| `triggerLine`, `count` | 녹색 채널 트리거 라인 y 위치(음수/`[]`는 비활성)와 반복 `Flip` 횟수 | `count` 생략 시 계속 출력 |
| `lum`, `ratio`, `lut`, `trigger` | 비-파이프라인 MATLAB 변환용 휘도 행렬, BTRR(Blue-To-Red Ratio), 257항목 보정 LUT, 트리거 위치(`1`/`'top'`, `2`/`'auto'`, `3`/`'middle'`) | `trigger` 생략 시 미출력 |

## 주의할 점

- 외장 박스형 VideoSwitcher는 `'SwitchMode'`의 `enableLuminanceMode` 값을 무시하고 RGB↔휘도 모드를 토글만 하므로, 장치 형태(`VideoSwitcherIsABox` 또는 `PsychtoolboxConfigDir('VideoSwitcher')` 설정 파일)를 정확히 구분해야 합니다.
- `'SetTrigger'`는 고정밀 휘도 모드에서만 동작하며 프레임당 최대 1회의 100μs TTL 펄스를 발생시킵니다.
- 이미징 파이프라인을 사용할 때는 `PsychImaging()`이 설정 파일(`SettingsforScreen_X.mat` 또는 `GlobalSettings.mat`)에서 `btrr`·`lut`를 자동 로드하며, 보정 LUT 드라이버 사용 시 `'SetBackgroundLuminanceHint'`로 배경 휘도를 알려주면 변환 속도를 크게 높일 수 있습니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychVideoSwitcher](https://psychtoolbox.org/docs/PsychVideoSwitcher) · 확인: 2026-12-26 · 관련: [PsychImaging](../PsychImaging.md), [CreatePseudoGrayLUT](CreatePseudoGrayLUT.md), [BitsPlusPlus](BitsPlusPlus.md)</sub>
