# DriftDemo4 — GLSL 절차적 텍스처 셰이더 격자 애니메이션 데모

> 📘 원문 번역본: [DriftDemo4 — 원문 충실 번역](../../docs-full-ko/PsychDemos/DriftDemo4.md)

이미지 행렬을 메모리에 저장하지 않고 GPU의 GLSL 절차적 텍스처 셰이더(`CreateProceduralSineGrating`)로 격자를 실시간 계산해 그리는 고속 데모입니다. 그리는 순간 모든 격자 매개변수를 동적으로 변경할 수 있으며, 아무 키나 누르면 종료합니다.

## 자주 쓰는 예시

```matlab
DriftDemo4;                        % 기본값(0도, 1 cyc/s, 1/360 cyc/px, 360px, 패치 회전)
DriftDemo4(45, 2, 1/60, 400, 0);   % 사각형 패치 자체를 45도 회전해 표시
DriftDemo4(45, 2, 1/60, 400, 1);   % 사각형 패치는 고정하고 내부 격자만 45도 회전
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `angle` | 격자 회전 각도(도) | `0` |
| `cyclespersecond` | 격자 이동 속도(초당 사이클 수) | `1` |
| `freq` | 사인 격자 공간 주파수(픽셀당 사이클 수) | `1/360` |
| `gratingsize` | 2차원 격자 패치의 너비와 높이(픽셀) | `360` |
| `internalRotation` | 회전 방식 (`0`: 사각형 패치 자체 회전, `1`: 사각형 패치 내부 격자만 회전) | `0` |

## 주의할 점

- GLSL 버텍스·프래그먼트 셰이더를 지원하는 그래픽 하드웨어에서만 동작합니다.
- Gabor 패치에는 `ProceduralGaborDemo`, 다수의 Gabor·격자 패치를 한 번에 고속으로 그릴 때는 `ProceduralGarboriumDemo`를 참고합니다.
- 파일 위치는 `Psychtoolbox/PsychDemos/DriftDemo4.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/DriftDemo4](https://psychtoolbox.org/docs/DriftDemo4) · 확인: 2026-12-26 · 관련: [DriftDemo](DriftDemo.md), [DriftDemo2](DriftDemo2.md), [DriftDemo3](DriftDemo3.md), [ProceduralGaborDemo](ProceduralGaborDemo.md), [ProceduralGarboriumDemo](ProceduralGarboriumDemo.md), [CreateProceduralSineGrating](../PsychGLImageProcessing/CreateProceduralSineGrating.md), [DrawTexture](../Screen/DrawTexture.md)</sub>
