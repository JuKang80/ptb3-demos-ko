# DriftTexturePrecisionTest — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/DriftTexturePrecisionTest
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [DriftTexturePrecisionTest — 텍스처 보간 서브픽셀 정밀도 측정](../../docs/PsychTests/DriftTexturePrecisionTest.md)

---

##### > Psychtoolbox > PsychTests

```matlab
DriftTexturePrecisionTest([highprecision=0][, verbose=0][, filterMode=1])
```

이 테스트는 그래픽 하드웨어의 텍스처 좌표 보간기(texture coordinate interpolators)에서 유용한 최소 서브텍셀(subtexel) 스텝 크기를 찾습니다. 최소 스텝 크기란 느린 서브픽셀 스크롤, 드리프팅 격자(drifting gratings) 등에서 그래픽 하드웨어가 의미 있는 이미지로 분해할 수 있는 가장 미세한 서브픽셀 이동 폭을 말합니다.

흑백이 번갈아 나타나는 패턴을 그려서 다시 읽어 들인 뒤, 패턴을 수평으로 아주 조금 이동시켜 다시 그리고 읽어 들여 두 이미지를 비교합니다. 두 이미지가 다르다면 하드웨어가 이중선형 텍스처 보간(bilinear texture interpolation)을 통해 그 서브픽셀 증분을 서로 다르게, 올바르게 이동된 두 이미지로 분해할 수 있다는 뜻입니다. 두 이미지가 같다면 그 증분은 이 하드웨어가 분해하기에 너무 작다는 뜻입니다. 더 이상 차이가 발견되지 않을 때까지 스텝 크기를 줄이는 여러 번의 반복을 통해 분해 가능한 최소 스텝 크기를 찾습니다.

ATI Mobility Radeon X1600(예: MacBook Pro)에서 분해 가능한 최소 스텝 크기는 1/64 픽셀이며, 이는 6비트 서브픽셀 정확도에 해당합니다.

선택적 플래그 `'highprecision'`을 `1` 또는 `2`로 설정하면 8비트 해상도의 정수 텍스처 대신 부동소수점 텍스처를 사용합니다. `1`은 16bpc 부동소수점 텍스처, `2`는 32bpc 부동소수점 텍스처를 선택합니다. `3` 또는 `4`로 설정하면 마찬가지로 16bpc 또는 32bpc 부동소수점 텍스처를 선택하되, 추가로 그래픽 칩의 하드웨어 고정 보간기 대신 특수 PTB GLSL 보간 셰이더를 사용합니다. 이는 연산 부담이 더 커서 느리지만, 더 높은 정밀도와 더 나은 분해능을 제공합니다.

---

- 원문 파일 경로: `Psychtoolbox/PsychTests/DriftTexturePrecisionTest.m`
