# FastFilteredNoiseDemo — GLSL 셰이더 실시간 노이즈 필터링·벤치마크 데모

> 📘 원문 번역본: [FastFilteredNoiseDemo — 원문 충실 번역](../../docs-full-ko/PsychDemos/FastFilteredNoiseDemo.md)

GLSL 프래그먼트 셰이더(`CreateGLOperator`)로 무작위 노이즈 패치를 실시간 생성·컨볼루션 필터링해 그리는 고속 데모입니다. `syncToVBL=0`과 다양한 패치 크기·커널 크기를 조합해 시스템 그래픽 처리 성능을 벤치마크할 수 있습니다.

## 자주 쓰는 예시

```matlab
FastFilteredNoiseDemo;                          % 기본값(검증 켬, 가우시안 흐림, 128px, 5x5 커널)
FastFilteredNoiseDemo(0, 1, 256, 7, 2, 0, 1);   % 검증 끄고 256px 2배 확대 벤치마크(VBL 비동기)
FastFilteredNoiseDemo(0, 0, 128, 5, 2);         % 필터링 없이(filtertype=0) 최근접 확대 노이즈 표시
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `validate` | GPU 필터 결과를 CPU `conv2` 결과와 비교 검증할지 여부 (`1`: 검증, `0`: 생략) | `1` |
| `filtertype` | 필터 종류 (`0`: 없음, `1`: 가우시안 흐림, `2`: Prewitt, `3`: Sobel, `4`: Laplacian, `5`: 분리 가우시안, `6`: 무작위 커널, `7`: 체커 커널) | `1` |
| `rectSize` | 생성할 정사각형 노이즈 이미지 크기(`rectSize`×`rectSize` 픽셀) | `128` |
| `kwidth` | 컨볼루션 커널 크기(`kwidth`×`kwidth`, 가변 커널 필터에 적용) | `5` |
| `scale` | 그리기 배율(최근접 이웃 보간으로 픽셀 복제 확대) | `1` |
| `syncToVBL` | 수직 귀선(VBL) 동기화 여부 (`1`: 동기화, `0`: 즉시 스왑해 최대 프레임률 측정) | `1` |
| `dontclear` | `Flip` 뒤 백버퍼 자동 지우기 생략 여부 (`1`: 생략해 구형 GPU에서 최대 ~1 ms 절감, `0`: 지움) | `0` |

## 주의할 점

- 노이즈 픽셀 간 통계적 독립성을 유지하기 위해 이중선형 필터링을 끄고 최근접 이웃(nearest neighbour) 필터로 확대합니다.
- `syncToVBL=0`은 모니터 주사율 제한 없이 순수 처리 여유를 측정하는 벤치마크 용도이며, 실제 실험에서는 시각적 티어링(tearing) 방지를 위해 `1`을 사용합니다.
- 알파 블렌딩 기반 마스킹 노이즈는 `FastMaskedNoiseDemo`를 참고합니다. 파일 위치는 `Psychtoolbox/PsychDemos/FastFilteredNoiseDemo.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/FastFilteredNoiseDemo](https://psychtoolbox.org/docs/FastFilteredNoiseDemo) · 확인: 2026-12-26 · 관련: [FastMaskedNoiseDemo](FastMaskedNoiseDemo.md), [FastNoiseDemo](FastNoiseDemo.md), [CreateGLOperator](../PsychGLImageProcessing/CreateGLOperator.md), [DrawTexture](../Screen/DrawTexture.md), [Flip](../Screen/Flip.md)</sub>
