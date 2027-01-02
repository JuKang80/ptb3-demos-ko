# ProceduralNoiseDemo — 절차적 셰이더 노이즈 패치 그리기·벤치마크

> 📘 원문 번역본: [ProceduralNoiseDemo — 원문 충실 번역](../../docs-full-ko/PsychDemos/ProceduralNoiseDemo.md)

GPU에서 실행되는 절차적 GLSL 텍스처 셰이더로 노이즈 패치를 빠르게 생성해 그리는 데모입니다. 속도 벤치마크와 노이즈 픽셀 분포 히스토그램 정확성 테스트를 함께 제공합니다.

## 자주 쓰는 예시

```matlab
ProceduralNoiseDemo;     % 기본 모드(0): 노이즈 패치 시각 확인
ProceduralNoiseDemo(1);  % 벤치마크 모드(1): 최대 그리기 속도 측정
ProceduralNoiseDemo(2);  % 검증 모드(2): 픽셀 리드백으로 히스토그램 분포 확인
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `benchmark` | 실행 모드 (`0`: 패치 표시, `1`: 최대 속도 벤치마크, `2`: 픽셀 리드백 히스토그램 검증) | `0` |

## 주의할 점

- GLSL 셰이딩 언어와 버텍스·프래그먼트 셰이더를 지원하는 그래픽 하드웨어에서만 동작하며, 성능과 정확도는 그래픽 카드 모델·드라이버 버전·OS에 따라 달라지므로 측정 전 대상 시스템에서 반드시 확인합니다.
- 프레임당 여러 패치를 그려야 할 때는 이 스크립트처럼 개별 호출하지 말고 `Screen('DrawTextures')` 일괄 그리기를 사용합니다(`DrawingSpeedTest.m` 참고).
- 파일 위치는 `Psychtoolbox/PsychDemos/ProceduralNoiseDemo.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/ProceduralNoiseDemo](https://psychtoolbox.org/docs/ProceduralNoiseDemo) · 확인: 2026-12-26 · 관련: [CreateProceduralNoise](../PsychGLImageProcessing/CreateProceduralNoise.md), [FastNoiseDemo](FastNoiseDemo.md), [NewFastFilteredNoiseDemo](NewFastFilteredNoiseDemo.md), [DrawTextures](../Screen/DrawTextures.md)</sub>
