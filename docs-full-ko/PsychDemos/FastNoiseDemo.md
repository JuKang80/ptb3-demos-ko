# FastNoiseDemo — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/FastNoiseDemo
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [FastNoiseDemo — 노이즈 패치 실시간 생성·벤치마크 데모](../../docs/PsychDemos/FastNoiseDemo.md)

---

##### > Psychtoolbox > PsychDemos

```matlab
FastNoiseDemo([numRects=1][, rectSize=128][, scale=1][, syncToVBL=1][, dontclear=0])
```

노이즈 패치를 실시간으로 빠르게 생성하고 그리는 방법을 시연합니다. 부하를 바꿔 가며 시스템을 벤치마크하는 데 사용할 수 있습니다. 이 데모가 유용했다면 알파 블렌딩(alpha-blending)으로 마스킹된 자극을 효율적으로 그리는 방법을 보여 주는 `FastMaskedNoiseDemo`도 함께 살펴보십시오.

### 매개변수

- `numRects`: 프레임당 생성해 그릴 무작위 패치의 개수입니다. (기본값: `1`)
- `rectSize`: 생성되는 무작위 노이즈 이미지의 크기(`rectSize` × `rectSize` 픽셀)입니다. 이 값은 Psychtoolbox 노이즈 텍스처의 크기이기도 합니다. (기본값: `128`)
- `scale`: 그리기 시 텍스처에 적용할 배율(scalefactor)입니다. 예를 들어 `scale = 2`로 설정하면 각 노이즈 픽셀이 복제되어 입력 노이즈 이미지보다 너비와 높이가 2배인 이미지가 그려집니다. 이 데모에서는 이중선형 필터링(bilinear filtering)이 아닌 최근접 이웃 필터(nearest neighbour filter)를 적용해 픽셀을 그대로 복제합니다. 이는 무작위 픽셀 값 간의 통계적 독립성(statistical independence)을 유지하는 데 중요합니다. (기본값: `1`)
- `syncToVBL`: `1`이면 버퍼 교체(bufferswap)를 수직 귀선(retrace)에 동기화합니다. `0`이면 그리기가 끝나는 즉시 버퍼를 교체합니다. `0`으로 설정하면 측정 프레임률이 모니터 주사율에 제한되지 않으므로 전체 시스템을 벤치마크하고 루프에 여유가 얼마나 남는지 감을 잡는 데 유용합니다. (기본값: `1`)
- `dontclear`: `1`로 설정하면 `Flip` 이후 백버퍼(backbuffer)를 배경색으로 자동 초기화하지 않습니다. 구형 그래픽 하드웨어에서 최대 1밀리초를 절약할 수 있습니다. (기본값: `0`)

### 벤치마크 예시 결과

MS-Windows XP SP3 환경의 Intel Pentium-4 3.2 GHz 머신과 NVidia GeForce 7800 GTX 그래픽 카드에서의 예시 결과입니다.

- 256 × 256 노이즈 픽셀 패치 2개(배율 1~5): 100 Hz 재그리기 속도
- 256 × 256 노이즈 픽셀 패치 1개(배율 1~5): 196 Hz 재그리기 속도
- 128 × 128 노이즈 픽셀 패치 2개(배율 1~5): 360~380 Hz 재그리기 속도
- 128 × 128 노이즈 픽셀 패치 1개(배율 1~5): 670 Hz 재그리기 속도

---

- 원문 파일 경로: `Psychtoolbox/PsychDemos/FastNoiseDemo.m`
