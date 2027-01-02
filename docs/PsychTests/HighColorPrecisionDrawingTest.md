# HighColorPrecisionDrawingTest — GPU 2D 그리기 수치 정밀도 테스트

> 📘 원문 번역본: [HighColorPrecisionDrawingTest — 원문 충실 번역](../../docs-full-ko/PsychTests/HighColorPrecisionDrawingTest.md)

2D 도형·Texture·Alpha 블렌딩 결과를 프레임버퍼에서 다시 읽어 배정밀도 기대값과 비교함으로써 GPU의 최대 색 오차와 유효 비트 깊이를 평가하는 테스트 함수입니다.

## 자주 쓰는 예시

```matlab
HighColorPrecisionDrawingTest;                      % 기본 설정으로 전체 정밀도 테스트 실행
HighColorPrecisionDrawingTest([], 16, [1 2 3], 1);  % 최대 16비트, 1~3번 블록만 실행하고 오차 그래프 표시
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `testconfig` | `[색클램핑, 프레임버퍼, 텍스처정밀도, 샘플러, 필터]` 벡터 (색클램핑 `-1/0/1`, 프레임버퍼 `0~4`, 텍스처 `0~2`, 샘플러 `0~2`, 필터 `0/1`) | PTB 최고 정밀도 자동 선택(`색클램핑=0` 기준) |
| `maxdepth` | 검증할 최대 비트 깊이 (구현상 상한 약 18비트) | `16` |
| `testblocks` | 실행할 테스트 블록 번호 벡터 (`1`: clearcolor, `2`: 2D 도형, `3`: 배치·DrawTexture·감마, `4`: globalAlpha/modulateColor, `5`: Alpha 블렌딩, `6`: 텍스트) | 전체 블록 실행 |
| `plotit` | `1`이면 의미 있는 테스트마다 오차 그래프 출력 | `0` (그래프 출력 안 함) |

## 주의할 점

- 결과는 프레임버퍼 정밀도, Alpha 블렌딩, Texture 필터링, OS·드라이버 조합에 크게 달라지므로 실제 자극 스크립트와 유사한 `testconfig`로 평가해야 합니다. 테스트 자체가 베타 단계여서 미검증 하드웨어·OS 조합에서는 실제보다 낮은 정밀도가 보고될 수 있습니다(5번 Alpha 블렌딩은 개발 중, 6번 텍스트 색 정밀도는 8비트 256단계 고정).
- 전체 블록을 모두 실행하면 수십 분에서 1시간 이상 소요될 수 있으므로 필요한 `testblocks`만 골라 실행하는 편이 실용적이며, 실행 중 왼쪽 마우스 버튼을 길게 누르면 현재 테스트를 중단할 수 있습니다.
- 파일 위치는 `Psychtoolbox/PsychTests/HighColorPrecisionDrawingTest.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/HighColorPrecisionDrawingTest](https://psychtoolbox.org/docs/HighColorPrecisionDrawingTest) · 확인: 2026-12-25 · 관련: [FloatTexturePrecisionTest](FloatTexturePrecisionTest.md), [DrawingIntoTexturesTest](DrawingIntoTexturesTest.md), [FillRect](../Screen/FillRect.md), [DrawTexture](../Screen/DrawTexture.md), [BlendFunction](../Screen/BlendFunction.md)</sub>
