# FastNoiseDemo — 노이즈 패치 실시간 생성·벤치마크 데모

> 📘 원문 번역본: [FastNoiseDemo — 원문 충실 번역](../../docs-full-ko/PsychDemos/FastNoiseDemo.md)

매 프레임 무작위 노이즈 패치를 실시간으로 생성해 화면에 빠르게 그리는 데모입니다. 패치 개수와 크기를 바꿔 가며 GPU·CPU의 자극 생성 성능을 벤치마크할 수 있습니다.

## 자주 쓰는 예시

```matlab
FastNoiseDemo;                      % 기본값(패치 1개, 128x128px, 배율 1, VBL 동기화)
FastNoiseDemo(2, 256, 2, 0, 1);     % 256x256 패치 2개를 2배 확대, VBL 비동기 벤치마크
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `numRects` | 매 프레임 생성해 그릴 무작위 노이즈 패치 개수 | `1` |
| `rectSize` | 생성할 정사각형 노이즈 이미지 크기(`rectSize`×`rectSize` 픽셀) | `128` |
| `scale` | 그리기 배율(최근접 이웃 보간으로 픽셀 복제 확대) | `1` |
| `syncToVBL` | `1`이면 수직 귀선(VBL)에 동기화, `0`이면 그리기 직후 즉시 스왑 | `1` |
| `dontclear` | `1`이면 `Flip` 뒤 백버퍼를 배경색으로 자동 지우지 않음 | `0` |

## 주의할 점

- 노이즈 픽셀 간 통계적 독립성을 보존하기 위해 이중선형 필터링 대신 최근접 이웃(nearest neighbour) 필터로 확대합니다.
- `syncToVBL`을 `0`으로 두면 모니터 주사율 제한 없이 최대 프레임률을 측정할 수 있으며, 구형 GPU에서는 `dontclear=1`로 프레임당 최대 1ms가량 절약할 수 있습니다.
- 알파 블렌딩 원형 조리개로 마스킹된 노이즈가 필요하면 `FastMaskedNoiseDemo`를 참고합니다. 파일 위치는 `Psychtoolbox/PsychDemos/FastNoiseDemo.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/FastNoiseDemo](https://psychtoolbox.org/docs/FastNoiseDemo) · 확인: 2026-12-26 · 관련: [FastMaskedNoiseDemo](FastMaskedNoiseDemo.md), [FastFilteredNoiseDemo](FastFilteredNoiseDemo.md), [DrawTexture](../Screen/DrawTexture.md), [Flip](../Screen/Flip.md)</sub>
