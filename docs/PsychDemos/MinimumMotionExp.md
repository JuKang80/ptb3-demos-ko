# MinimumMotionExp — 최소 운동 휘도 측정 실험

> 📘 원문 번역본: [MinimumMotionExp — 원문 충실 번역](../../docs-full-ko/PsychDemos/MinimumMotionExp.md)

Anstis와 Cavanagh(1987)의 바람개비형 정현파 최소 운동 자극을 제시해 빨강/초록·파랑/초록·파랑/빨강 형광체 간 등휘도를 측정하는 독립 실행 실험 스크립트입니다. 마우스로 두 형광체의 세기 비율을 조절해 시계·반시계 방향 운동이 역위상 깜빡임으로 전환되는 등휘도점을 빠르고 정밀하게 찾습니다(1 Hz / 1 cpd까지 지원).

## 자주 쓰는 예시

```matlab
MinimumMotionExp;     % 결과 파일 저장 없이 최소 운동 등휘도 측정 실행
MinimumMotionExp(1);  % 측정 결과를 파일로 저장하며 실행
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `writeResult` | `1`이면 측정 결과를 파일로 저장(기본값에서는 결과 파일 쓰기 비활성화) | `0` |

## 주의할 점

- 자극은 `CLUT` 애니메이션(팔레트 모드)으로 생성하며, 스크립트 내부의 `BPP`가 `0`이 아니면 DVI 비디오 출력이 CRS Bits++ 또는 DataPixx/ViewPixx 장치를 거친다고 가정합니다. 해당 장치를 쓰지 않으면 `BPP`를 `0`으로 설정해야 합니다.
- Psychtoolbox 3와 MATLAB 7.4 이상 또는 Octave 3.2 이상이 필요하며, 선택적으로 감마 파일을 입력하거나 기본 감마 설정을 사용할 수 있습니다.
- 조정 중 평균 자극 색도와 휘도는 일정하게 유지되며, 최종 보고값은 각 형광체가 최대 세기일 때의 휘도 비율입니다. 파일 위치는 `Psychtoolbox/PsychDemos/PsychExampleExperiments/MinimumMotionExp.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/MinimumMotionExp](https://psychtoolbox.org/docs/MinimumMotionExp) · 확인: 2026-12-26 · 관련: [BitsPlusPlus](../PsychGLImageProcessing/BitsPlusPlus.md), [DatapixxToolbox](../PsychHardware/DatapixxToolbox.md)</sub>
