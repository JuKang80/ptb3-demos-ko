# SetStereoBlueLineSyncParameters — 프레임 순차 스테레오 셔터 안경 동기화 선 설정

> 📘 원문 번역본: [SetStereoBlueLineSyncParameters — 원문 충실 번역](../../docs-full-ko/PsychGLImageProcessing/SetStereoBlueLineSyncParameters.md)

프레임 순차 스테레오 모드(셔터 안경·CrystalEyes 등)에서 화면 하단에 그려지는 좌우안 동기화 선(blue line sync)의 수직 위치, 가로 길이 비율, 색상을 설정하거나 활성화합니다.

## 자주 쓰는 예시

```matlab
% 기본 흰색 동기화 선 대신 고전적인 파란색 동기화 선([0 0 1])으로 설정
SetStereoBlueLineSyncParameters(win, [], 0.25, [0, 0, 1]);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `win` | 프레임 순차 스테레오 모드로 연 온스크린 창 핸들 | 생략 불가 |
| `vPos` | 동기화 선의 수직 시작 위치 (픽셀; 해당 위치부터 3스캔라인 높이로 그림) | `windowHeight - 1` |
| `hFraction` | 좌안 동기화 선 길이 비율 (`hFraction * windowWidth`; 우안은 `(1 - hFraction) * windowWidth`) | `0.25` |
| `lineColor` | 동기화 선의 `[R, G, B]` 채널 강도 (`0.0–1.0` 범위) | `[1, 1, 1]` (흰색) |

## 주의할 점

- `Screen('OpenWindow', ...)` 또는 `PsychImaging('OpenWindow', ...)`으로 프레임 순차 스테레오 창을 연 직후에 호출합니다. 동기화 선이 아직 꺼져 있다면 이 호출로 자동 활성화됩니다.
- 일부 CrystalEyes 장비가 순수 파란색(`[0, 0, 1]`) 신호를 잘 감지하지 못하는 문제 때문에 기본 색상은 흰색(`[1, 1, 1]`)이며, 드라이버 오배치 회피를 위해 `vPos`부터 `vPos + 2`까지 3스캔라인 두께로 그립니다.
- 스테레오 모드 `11`이나 모드 `1`에서 `11`로 자동 폴백된 환경에서는 별도로 호출하지 않아도 기본 동기화 선이 자동 활성화됩니다.

---
<sub>출처: [psychtoolbox.org/docs/SetStereoBlueLineSyncParameters](https://psychtoolbox.org/docs/SetStereoBlueLineSyncParameters) · 확인: 2026-12-26 · 관련: [ImagingStereoDemo](../PsychDemos/ImagingStereoDemo.md), [SelectStereoDrawBuffer](../Screen/SelectStereoDrawBuffer.md), [OpenWindow](../Screen/OpenWindow.md)</sub>
