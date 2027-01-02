# FastMaskedNoiseDemo — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/FastMaskedNoiseDemo
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [FastMaskedNoiseDemo — 원형 조리개로 노이즈 패치 빠르게 그리기 데모](../../docs/PsychDemos/FastMaskedNoiseDemo.md)

---

##### > Psychtoolbox > PsychDemos

```matlab
FastMaskedNoiseDemo([numRects=1][, rectSize=128][, scale=1])
```

노이즈 패치(noise patches)를 실시간으로 빠르게 생성하고 그리는 방법을 시연합니다. 패치들은 Alpha 블렌딩(alpha-blending)을 통해 원형 조리개(circular apertures) 너머로 표시됩니다.

- `numRects`: 프레임당 생성하여 그릴 무작위 패치의 개수입니다.
- `rectSize`: 생성되는 무작위 노이즈 이미지의 크기(`rectSize` × `rectSize` 픽셀)입니다. 이는 Psychtoolbox 노이즈 텍스처의 크기이기도 합니다.
- `scale`: 그리기 도중 텍스처에 적용할 확대 배율(scalefactor)입니다. 예를 들어 `scale = 2`로 설정하면 각 노이즈 픽셀이 복제되어 입력 노이즈 이미지보다 너비와 높이가 각각 2배인 이미지가 그려집니다. 이 데모에서는 최근접 이웃 필터(nearest neighbour filter)를 적용하므로 픽셀이 이중선형 보간되지 않고 그대로 복제됩니다. 이는 무작위 픽셀 값들의 통계적 독립성을 유지하는 데 중요합니다!

매개변수를 여러 가지로 조절하면서 `FastNoiseDemo`와 성능을 비교해 보면 다음 사항을 확인할 수 있습니다.

- 최신 그래픽 하드웨어에서는 자극을 더 큰 크기로 확대(scaling)하는 비용이 거의 들지 않으므로, 원한다면 저해상도 노이즈 자극을 생성해 디스플레이 영역의 아주 큰 부분을 채울 수도 있습니다.
- 조리개(aperture)를 그리는 비용 역시 거의 들지 않습니다. 즉, 이 데모는 마스킹이 없는 `FastNoiseDemo`와 거의 같은 속도로 동작합니다. 이는 최신 그래픽 하드웨어가 텍스처 그리기와 Alpha 블렌딩에 고도로 최적화되어 있기 때문입니다. 조리개 텍스처는 그리기를 가속하기 위해 빠른 온보드 VRAM 메모리에 캐시됩니다.
- 그리기 속도는 자극 이미지의 특성보다는 MATLAB이 새로운 무작위 점 숫자 행렬(random dot number matrices)을 얼마나 빠르게 계산할 수 있는지에 의해 주로 제한됩니다.

---

- 원문 파일 경로: `Psychtoolbox/PsychDemos/FastMaskedNoiseDemo.m`
