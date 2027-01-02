# SetAnaglyphStereoParameters — 애너글리프 스테레오 채널 게인·모드 실시간 조정

> 📘 원문 번역본: [SetAnaglyphStereoParameters — 원문 충실 번역](../../docs-full-ko/PsychGLImageProcessing/SetAnaglyphStereoParameters.md)

이미징 파이프라인으로 연 애너글리프(anaglyph) 스테레오 창의 좌우안 색상 게인, 휘도 변환 가중치, 반전 모드, 컬러 애너글리프 행렬, 모노스코픽 오버레이를 실행 중에 변경합니다.

## 자주 쓰는 예시

```matlab
% stereomode 6(Red-Green)으로 창을 연 뒤 우안 녹색 게인을 70%로 낮춰 크로스토크 보정
PsychImaging('PrepareConfiguration');
win = PsychImaging('OpenWindow', screenid, 0, [], [], [], 6);
oldRight = SetAnaglyphStereoParameters('RightGains', win, [0.0 0.7 0.0]);
SetAnaglyphStereoParameters('OptimizedColorAnaglyphMode', win);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `subcommand` | 설정 명령 (`'LeftGains'`, `'RightGains'`, `'ColorToLuminanceWeights'`, `'BackgroundColorBias'`, `'InvertedMode'`, `'NormalMode'`, `'ColorAnaglyphMode'`, `'OptimizedColorAnaglyphMode'`, `'FullColorAnaglyphMode'`, `'HalfColorAnaglyphMode'`, `'GrayAnaglyphMode'`, `'CreateMonoOverlay'`, `'CreateGreenOverlay'`, `'CreateBlueOverlay'`, `'GetHandle'`) | 생략 불가 |
| `windowPtr` | `PsychImaging('OpenWindow', ...)`로 연 애너글리프 스테레오 창 핸들 | 생략 불가 |
| `[red green blue]` / 추가 인자 | 게인·가중치 3요소 벡터 또는 `'ColorAnaglyphMode'`의 `LeftMatrix`, `RightMatrix`(3×3), `Gamma` | 명령별 기본값 또는 현재값 조회 |

반환값 `retval`은 명령에 따라 직전 게인/가중치 벡터, 생성된 오버레이 창 핸들, 또는 애너글리프 GLSL 셰이더 핸들(`'GetHandle'`)입니다.

## 주의할 점

- 애너글리프 스테레오 모드(`6`: Red-Green, `7`: Green-Red, `8`: Red-Blue, `9`: Blue-Red)와 `PsychImaging` 파이프라인이 활성화되어 있어야 합니다.
- 스테레오 모드 `2`·`3`·`4`·`5`·`10`에서 `DisplayColorCorrection` `'AnaglyphStereo'`를 붙인 경우에는 `'ColorAnaglyphMode'` 계열 고급 명령만 동작하며, `'InvertedMode'`·단순 게인·NTSC 가중치 변경은 지원되지 않습니다.
- `'CreateMonoOverlay'`로 만든 오버레이 창은 알파가 `0`인 곳에는 스테레오 자극이 보이고 `0`보다 큰 곳에는 애너글리프 변환 없는 지시문·응시점 등이 표시됩니다.

---
<sub>출처: [psychtoolbox.org/docs/SetAnaglyphStereoParameters](https://psychtoolbox.org/docs/SetAnaglyphStereoParameters) · 확인: 2026-12-26 · 관련: [ImagingStereoDemo](../PsychDemos/ImagingStereoDemo.md), [PsychColorCorrection](PsychColorCorrection.md), [PsychImaging](../PsychImaging.md)</sub>
