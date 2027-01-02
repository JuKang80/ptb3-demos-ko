# GarboriumDemo — 다수의 가보 패치 고속 중첩 그리기 데모

> 📘 원문 번역본: [GarboriumDemo — 원문 충실 번역](../../docs-full-ko/PsychDemos/GarboriumDemo.md)

`Screen('DrawTextures')`와 알파 블렌딩, 부동소수점 이미징 파이프라인을 결합해 위치·크기·방향이 다른 수백 개의 가보(Gabor) 패치를 수학적으로 정확하게 선형 중첩해 그리는 데모입니다.

## 자주 쓰는 예시

```matlab
GarboriumDemo;          % 기본값(가보 패치 200개, 패치 전체 회전)으로 실행
GarboriumDemo(500, 1);  % 패치 500개를 내부 텍스처 회전 모드로 표시
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `ngabors` | 매 프레임 그릴 가보 패치 개수 | `200` |
| `internalRotation` | `1`이면 내부 텍스처 회전 방식 사용, `0`이면 패치 전체 회전 | `0` |

## 주의할 점

- CPU에서 큰 합성 이미지를 매번 계산하는 대신 GPU 알파 블렌딩으로 선형 중첩을 처리해 경우에 따라 100배 이상 빠르게 동작합니다.
- 부동소수점 프레임버퍼와 알파 블렌딩을 지원하는 GPU(ATI Radeon X1000 이상, NVIDIA GeForce 6000 이상)가 필요하며, 미지원 환경에서는 중단됩니다.
- 키보드 아무 키나 누르면 종료합니다. 파일 위치는 `Psychtoolbox/PsychDemos/GarboriumDemo.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/GarboriumDemo](https://psychtoolbox.org/docs/GarboriumDemo) · 확인: 2026-12-26 · 관련: [DrawTextures](../Screen/DrawTextures.md), [BlendFunction](../Screen/BlendFunction.md), [ProceduralGaborDemo](ProceduralGaborDemo.md), [CreateProceduralGabor](../PsychGLImageProcessing/CreateProceduralGabor.md)</sub>
