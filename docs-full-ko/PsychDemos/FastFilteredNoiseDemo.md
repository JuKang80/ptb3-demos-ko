# FastFilteredNoiseDemo — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/FastFilteredNoiseDemo
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [FastFilteredNoiseDemo — GLSL 셰이더 실시간 노이즈 필터링·벤치마크 데모](../../docs/PsychDemos/FastFilteredNoiseDemo.md)

---

##### > Psychtoolbox > PsychDemos

```matlab
FastFilteredNoiseDemo([validate=1][, filtertype=1][, rectSize=128][, kwidth=5][, scale=1][, syncToVBL=1][, dontclear=0])
```

GLSL 프래그먼트 셰이더(GLSL fragment shaders)를 사용하여 노이즈 패치(noise patches)를 실시간으로 빠르게 생성, 필터링하고 그리는 방법을 시연합니다.

부하를 변화시키며 시스템을 벤치마크하는 용도로 사용할 수 있습니다. 이 데모가 마음에 든다면 Alpha 블렌딩(alpha-blending)을 사용해 마스킹된 자극을 효율적으로 그리는 방법을 보여 주는 `FastMaskedNoiseDemo`도 함께 확인해 보십시오.

- `filtertype`: 적용할 필터 유형입니다. 지원되는 필터는 코드 아래의 `switch` 문을 참조하십시오. `0`은 필터링 없음을 선택하며, `1`은 가우시안 블러(Gaussian blur)입니다.
- `rectSize`: 생성되는 무작위 노이즈 이미지의 크기(`rectSize` × `rectSize` 픽셀)입니다. 이는 Psychtoolbox 노이즈 텍스처의 크기이기도 합니다.
- `kwidth`: 가변 커널 크기를 지원하는 필터의 커널 크기입니다. `kwidth` × `kwidth` 합성곱 커널(convolution kernel)을 생성합니다.
- `scale`: 그리기 도중 텍스처에 적용할 확대 배율(scalefactor)입니다. 예를 들어 `scale = 2`로 설정하면 각 노이즈 픽셀이 복제되어 입력 노이즈 이미지보다 너비와 높이가 각각 2배인 이미지가 그려집니다. 이 데모에서는 최근접 이웃 필터(nearest neighbour filter)를 적용하므로 픽셀이 이중선형 보간(bilinearly filtered)되지 않고 그대로 복제됩니다. 이는 무작위 픽셀 값들의 통계적 독립성(statistical independence)을 유지하는 데 중요합니다!
- `syncToVBL`: `1`은 버퍼 스왑(bufferswaps)을 수직 귀선(retrace)에 동기화합니다. `0`은 그리기가 완료되자마자 즉시 스왑합니다. `0` 값은 측정되는 프레임률이 모니터 주사율에 의해 제한되지 않으므로 전체 시스템을 벤치마크하는 데 유용하며, 루프에 얼마나 많은 여유 시간(headroom)이 남아 있는지 파악할 수 있게 해 줍니다.
- `dontclear`: `1`로 설정하면 `Flip` 이후 백버퍼(backbuffer)를 자동으로 배경색으로 지우지 않습니다. 구형 그래픽 하드웨어에서 최대 1밀리초를 절약할 수 있습니다.

MS-Windows XP SP3가 실행되는 Intel Pentium-4 3.2 Ghz 머신과 NVidia GeForce 7800 GTX 그래픽 카드에서의 예시 결과:

- 각각 256 × 256 노이즈 픽셀인 패치 2개를 1~5 사이의 임의 배율로 확대할 때 재그리기 속도(redraw rate) 100 Hz.
- 256 × 256 노이즈 픽셀 패치 1개를 1~5 사이의 임의 배율로 확대할 때 재그리기 속도 196 Hz.
- 각각 128 × 128 노이즈 픽셀인 패치 2개를 1~5 사이의 임의 배율로 확대할 때 재그리기 속도 360 - 380 Hz.
- 128 × 128 노이즈 픽셀 패치 1개를 1~5 사이의 임의 배율로 확대할 때 재그리기 속도 670 Hz.

---

- 원문 파일 경로: `Psychtoolbox/PsychDemos/FastFilteredNoiseDemo.m`
