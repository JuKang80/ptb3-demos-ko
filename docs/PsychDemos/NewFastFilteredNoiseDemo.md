# NewFastFilteredNoiseDemo — GLSL 셰이더 실시간 노이즈 필터링 데모

> 📘 원문 번역본: [NewFastFilteredNoiseDemo — 원문 충실 번역](../../docs-full-ko/PsychDemos/NewFastFilteredNoiseDemo.md)

GLSL 프래그먼트 셰이더로 무작위 노이즈 패치를 실시간 생성·필터링해 화면에 그리는 데모입니다. 필터 종류, 커널 크기, 패치 크기, 배율 등 부하 조건을 바꿔 가며 시스템의 그래픽 성능을 벤치마크할 수 있습니다.

## 자주 쓰는 예시

```matlab
NewFastFilteredNoiseDemo;                  % 기본 가우시안 블러(128x128, 커널 5x5) 실행
NewFastFilteredNoiseDemo(1, 256, 5, 2, 0); % VBL 동기화 끄고 256x256 패치 2배 확대 벤치마크
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `filtertype` | 적용할 필터 종류 (`0`: 필터링 없음, `1`: 가우시안 블러, 추가 필터는 소스 `switch` 문 참고) | `1` |
| `rectSize` | 생성할 무작위 노이즈 `Texture`의 한 변 픽셀 크기 (`rectSize x rectSize`) | `128` |
| `kwidth` | 크기 조절 가능한 필터의 컨볼루션 커널 크기 (`kwidth x kwidth`) | `5` |
| `scale` | 그리기 시 `Texture`에 적용할 확대 배율(최근접 이웃 필터로 픽셀 복제) | `1` |
| `syncToVBL` | `1`이면 VBL에 맞춰 버퍼 스왑, `0`이면 그리기 완료 즉시 스왑(벤치마크용) | `1` |
| `dontclear` | `1`이면 `Flip` 후 백버퍼를 배경색으로 자동 지우지 않음(구형 GPU에서 최대 1 ms 절약) | `0` |
| `validate` | 필터링 출력 검증 플래그 | `0` |

## 주의할 점

- 확대(`scale`) 시 이중선형(bilinear) 필터링 대신 최근접 이웃(nearest-neighbor) 필터링으로 픽셀을 복제하여 무작위 픽셀 값의 통계적 독립성을 지킵니다.
- `syncToVBL=0`으로 두면 모니터 주사율에 묶이지 않고 시스템의 최대 프레임률을 측정해 루프 여유를 가늠할 수 있습니다(구형 Pentium-4 3.2 GHz + GeForce 7800 GTX 기준 `128x128` 패치 1개 약 670 Hz·2개 360~380 Hz, `256x256` 패치 1개 196 Hz·2개 100 Hz).
- Alpha 블렌딩으로 마스킹된 노이즈 자극을 효율적으로 그리는 방법은 `FastMaskedNoiseDemo`를 참고합니다. 파일 위치는 `Psychtoolbox/PsychDemos/NewFastFilteredNoiseDemo.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/NewFastFilteredNoiseDemo](https://psychtoolbox.org/docs/NewFastFilteredNoiseDemo) · 확인: 2026-12-26 · 관련: [FastMaskedNoiseDemo](FastMaskedNoiseDemo.md), [FastNoiseDemo](FastNoiseDemo.md), [CreateProceduralNoise](../PsychGLImageProcessing/CreateProceduralNoise.md), [Flip](../Screen/Flip.md)</sub>
