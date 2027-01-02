# VignettingCorrectionDemo — 디스플레이 비네팅·픽셀별 이득 보정 데모

> 📘 원문 번역본: [VignettingCorrectionDemo — 원문 충실 번역](../../docs-full-ko/PsychDemos/VignettingCorrectionDemo.md)

프로젝터 렌즈 비네팅이나 평면 패널의 시야각 불균일성처럼 디스플레이의 공간적 휘도·색 편차를 픽셀별 이득 행렬(gain matrix)로 자동 보정하는 디비네팅(devignetting) 데모입니다. 키를 두 번 누르면 종료합니다.

## 자주 쓰는 예시

```matlab
VignettingCorrectionDemo;       % 기본 휘도 이득 보정(최대 정밀도) 실행
VignettingCorrectionDemo(1, 1); % 색 채널별 이득 보정, 균형 정밀도·속도 모드 실행
VignettingCorrectionDemo(0, 0); % 휘도 이득 보정, 최대 속도 모드 실행
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `docolor` | `0`이 아니면 전체 휘도 대신 색 채널별 이득을 개별 계산·적용 | `0` (휘도 이득) |
| `precision` | 정밀도·속도 선택(`2`: 최대 정밀도·최소 속도, `1`: 균형, `0`: 최대 속도·최소 정밀도) | 최대 정밀도(`2`) |

## 주의할 점

- 픽셀별 이득 보정은 GPU 메모리와 연산량을 많이 사용하므로, 색 채널별 보정(`docolor = 1`)을 켜거나 정밀도·디스플레이 해상도가 높을수록 처리 속도가 느려집니다.
- 실시간으로 원활한 보정 성능을 내려면 최신 그래픽 하드웨어가 필요합니다.
- 이득 보정의 수학적 원리와 세부 파라미터는 `help PsychImaging`의 `'ColorCorrection'` 절과 `help PsychColorCorrection`의 `'GainMatrix'` 절을 참고합니다. 파일 위치는 `Psychtoolbox/PsychDemos/VignettingCorrectionDemo.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/VignettingCorrectionDemo](https://psychtoolbox.org/docs/VignettingCorrectionDemo) · 확인: 2026-12-26 · 관련: [PsychImaging](../PsychImaging.md), [PsychColorCorrection](../PsychGLImageProcessing/PsychColorCorrection.md)</sub>
