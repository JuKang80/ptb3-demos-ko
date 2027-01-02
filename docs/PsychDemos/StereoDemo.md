# StereoDemo — 레거시 스테레오 자극 제시 데모

> 📘 원문 번역본: [StereoDemo — 원문 충실 번역](../../docs-full-ko/PsychDemos/StereoDemo.md)

OpenGL-Psychtoolbox의 구형(레거시) 스테레오 출력 모드로 양안 입체 자극을 제시하는 데모입니다. 아무 키나 누르면 종료합니다.

## 자주 쓰는 예시

```matlab
StereoDemo(8);  % 모드 8(Red-Blue 애너글리프)으로 스테레오 데모 실행
StereoDemo(4);  % 모드 4(좌/우 자유 융합, Windows 듀얼 디스플레이용) 실행
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `stereoMode` | 스테레오 알고리즘 모드 (`0`: 모노, `1`: 프레임 순차 셔터 안경, `2`/`3`: 상·하 분할, `4`/`5`: 좌·우 자유/교차 융합, `6`~`9`: 애너글리프 RG/GR/RB/BR, `10`: 듀얼 창, `11`: Screen 내장 프레임 순차) | *(필수)* |

## 주의할 점

- **사용 중단(DEPRECATED)**: 이 데모는 레거시 스테레오 지원 방식만 보여 줍니다. 최신 그래픽 카드에서는 훨씬 유연하고 안정적인 `ImagingStereoDemo`를 사용합니다.
- 모드 `1`은 운영체제가 지원하는 셔터 안경(예: CrystalEyes)이 필요하며, 모드 `2`(lefteye=top)·`3`(lefteye=bottom)은 상·하 분할 스테레오 하드웨어용, 모드 `4`는 Windows에서 `screenid` `0`과 함께 쓰는 듀얼 디스플레이 스테레오 출력용입니다.
- 모드 `10`(듀얼 창 스테레오)은 주로 macOS 듀얼 디스플레이에 유용하며, 첫째 창으로 그리기·`Flip` 명령을 보내면 PTB가 양안 출력을 처리합니다. 지원되지 않는 구형 하드웨어에서는 오류와 함께 중단됩니다. 파일 위치는 `Psychtoolbox/PsychDemos/StereoDemo.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/StereoDemo](https://psychtoolbox.org/docs/StereoDemo) · 확인: 2026-12-26 · 관련: [ImagingStereoDemo](ImagingStereoDemo.md), [StereoViewer](StereoViewer.md)</sub>
