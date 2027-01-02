# ProceduralGarboriumDemo — 절차적 셰이더 Gabor 패치 수백 개 일괄 그리기

> 📘 원문 번역본: [ProceduralGarboriumDemo — 원문 충실 번역](../../docs-full-ko/PsychDemos/ProceduralGarboriumDemo.md)

`CreateProceduralGabor()`와 `Screen('DrawTextures')`를 결합해 위치·크기·방향·위상·종횡비가 실시간으로 변하는 수백 개의 Gabor 패치를 한 번에 그리는 데모입니다. Alpha 블렌딩과 이미징 파이프라인으로 겹치는 패치의 수학적으로 정확한 선형 중첩을 시연하며 아무 키나 누르면 종료합니다.

## 자주 쓰는 예시

```matlab
ProceduralGarboriumDemo;       % 기본 200개 절차적 Gabor 패치 애니메이션 실행
ProceduralGarboriumDemo(500);  % 프레임당 500개 Gabor 패치 일괄 그리기
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `ngabors` | 애니메이션 한 프레임에 그릴 절차적 Gabor 패치 개수 | `200` |

## 주의할 점

- GPU GLSL 셰이더가 그리기 시점에 Gabor 공식을 즉석 계산하므로 MATLAB 행렬 재계산이나 리샘플링 아티팩트 없이 대비·주파수·위상·종횡비를 매 프레임 바꿀 수 있으며, CPU 사전 계산 대비 경우에 따라 100배 이상 빠릅니다.
- 부동소수점 프레임버퍼와 GLSL 셰이더를 지원하는 그래픽 하드웨어(예: ATI Radeon X1000 이상, NVIDIA GeForce 6000 이상)가 필요합니다.
- 사용자 정의 자극을 직접 만들려면 GLSL 셰이더를 작성해야 하므로 학습 곡선이 가파르며, 기본 제공 자극은 `CreateProcedural*` 함수 계열을 확인합니다. 파일 위치는 `Psychtoolbox/PsychDemos/ProceduralGarboriumDemo.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/ProceduralGarboriumDemo](https://psychtoolbox.org/docs/ProceduralGarboriumDemo) · 확인: 2026-12-26 · 관련: [CreateProceduralGabor](../PsychGLImageProcessing/CreateProceduralGabor.md), [ProceduralGaborDemo](ProceduralGaborDemo.md), [GarboriumDemo](GarboriumDemo.md), [DrawTextures](../Screen/DrawTextures.md)</sub>
