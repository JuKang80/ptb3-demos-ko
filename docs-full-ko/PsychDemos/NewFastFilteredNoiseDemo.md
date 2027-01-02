# NewFastFilteredNoiseDemo — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/NewFastFilteredNoiseDemo
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [NewFastFilteredNoiseDemo — GLSL 셰이더 실시간 노이즈 필터링 데모](../../docs/PsychDemos/NewFastFilteredNoiseDemo.md)

---

##### > Psychtoolbox > PsychDemos

```matlab
NewFastFilteredNoiseDemo([filtertype=1][, rectSize=128][, kwidth=5][, scale=1][, syncToVBL=1][, dontclear=0][, validate=0])
```

GLSL 프래그먼트 셰이더(fragment shaders)를 사용해 즉석에서(on-the-fly) 노이즈 패치를 빠르게 생성, 필터링 및 그리는 방법을 시연합니다.

부하를 달리하면서 시스템을 벤치마킹하는 데 사용해 보십시오. 이 데모가 마음에 든다면 알파 블렌딩(alpha-blending)으로 마스크가 적용된 자극을 효율적으로 그리는 방법을 보여 주는 `FastMaskedNoiseDemo`도 함께 살펴보십시오.

- `filtertype`: 적용할 필터 유형입니다. 지원되는 필터는 코드 아래쪽의 `switch` 문을 참고하십시오. `0`은 필터링 없음을, `1`은 가우시안 블러(Gaussian blur)를 선택합니다.
- `rectSize`: 생성할 무작위 노이즈 이미지의 크기(`rectSize` x `rectSize` 픽셀)입니다. 이는 Psychtoolbox 노이즈 텍스처의 크기이기도 합니다.
- `kwidth`: 가변 커널 크기를 지원하는 필터의 커널 크기입니다. `kwidth` x `kwidth` 크기의 합성곱 커널(convolution kernel)을 생성합니다.
- `scale`: 그리기 시 텍스처에 적용할 확대 배율(scalefactor)입니다. 예를 들어 `scale = 2`로 설정하면 각 노이즈 픽셀이 복제되어 입력 노이즈 이미지보다 가로와 세로가 두 배 큰 이미지로 그려집니다. 이 데모에서는 최근접 이웃 필터(nearest neighbour filter)가 적용됩니다. 즉, 무작위 픽셀 값의 통계적 독립성을 보존하기 위해 이중선형(bilinear) 필터링을 하지 않고 픽셀을 그대로 복제합니다!
- `syncToVBL`: `1` = 버퍼 스왑을 수직 귀선(retrace)에 동기화합니다. `0` = 그리기가 끝나자마자 즉시 스왑합니다. `0` 값은 측정되는 프레임 속도가 모니터 주사율에 제한되지 않으므로 전체 시스템을 벤치마킹하고 루프에 여유 성능(headroom)이 얼마나 남았는지 가늠하는 데 유용합니다.
- `dontclear`: `1`로 설정하면 플립 후 백버퍼를 배경색으로 자동 초기화하지 않습니다. 구형 그래픽 하드웨어에서 최대 1밀리초를 절약할 수 있습니다.

MS-Windows XP SP3에서 실행한 Intel Pentium-4 3.2 GHz 머신 + NVidia GeForce 7800 GTX 그래픽 카드 기준 예시 결과:

- 각각 `256 x 256` 노이즈 픽셀인 패치 2개를 1~5배 사이의 임의 배율로 확대하면 다시 그리기 속도 100 Hz가 나옵니다.
- `256 x 256` 노이즈 픽셀 패치 1개를 1~5배 사이의 임의 배율로 확대하면 다시 그리기 속도 196 Hz가 나옵니다.
- 각각 `128 x 128` 노이즈 픽셀인 패치 2개를 1~5배 사이의 임의 배율로 확대하면 다시 그리기 속도 360~380 Hz가 나옵니다.
- `128 x 128` 노이즈 픽셀 패치 1개를 1~5배 사이의 임의 배율로 확대하면 다시 그리기 속도 670 Hz가 나옵니다.

---

- 원문 파일 경로: `Psychtoolbox/PsychDemos/NewFastFilteredNoiseDemo.m`
