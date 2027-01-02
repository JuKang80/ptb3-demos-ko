# DriftTexturePrecisionTest — 텍스처 보간 서브픽셀 정밀도 측정

> 📘 원문 번역본: [DriftTexturePrecisionTest — 원문 충실 번역](../../docs-full-ko/PsychTests/DriftTexturePrecisionTest.md)

그래픽 하드웨어의 Texture 좌표 보간기가 느린 서브픽셀 스크롤이나 드리프팅 격자에서 유의미하게 해상할 수 있는 최소 서브텍셀(subtexel) 이동 단계 크기를 측정하는 테스트 함수입니다.

## 자주 쓰는 예시

```matlab
DriftTexturePrecisionTest;           % 기본 8비트 정수 Texture로 최소 서브픽셀 단계 측정
DriftTexturePrecisionTest(2);        % 32bpc 부동소수점 Texture 정밀도 측정
DriftTexturePrecisionTest(4, 1, 1);  % 32bpc + PTB GLSL 보간 셰이더, 상세 로그 출력
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `highprecision` | `0`: 8비트 정수 Texture, `1`: 16bpc 부동소수점 Texture, `2`: 32bpc 부동소수점 Texture, `3`/`4`: 각각 16bpc/32bpc에 PTB GLSL 보간 셰이더 추가 사용 | `0` |
| `verbose` | `1`이면 프레임별 샘플 픽셀 값과 차이(Delta)를 명령 창에 출력 | `0` |
| `filterMode` | `Screen('DrawTexture')`에 전달할 Texture 필터링 모드 | `1` (이중선형 보간) |

## 주의할 점

- 흑백 교대 패턴을 미세하게 가로 이동시켜 그린 뒤 `Screen('GetImage')`로 읽어 두 프레임을 비교하며, 픽셀 차이가 사라질 때까지 이동 단계를 줄여 최소 해상 가능 단계(예: ATI Mobility Radeon X1600 기준 `1/64` 픽셀, 6비트 서브픽셀 정확도)를 찾습니다.
- `highprecision`을 `3` 또는 `4`로 설정하면 GPU 내장 보간기 대신 PTB GLSL 보간 셰이더를 사용해 연산 부담은 커지지만 더 높은 정밀도와 해상도를 기대할 수 있습니다. 파일 위치는 `Psychtoolbox/PsychTests/DriftTexturePrecisionTest.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/DriftTexturePrecisionTest](https://psychtoolbox.org/docs/DriftTexturePrecisionTest) · 확인: 2026-12-25 · 관련: [MakeTexture](../Screen/MakeTexture.md), [DrawTexture](../Screen/DrawTexture.md), [FloatTexturePrecisionTest](FloatTexturePrecisionTest.md)</sub>
