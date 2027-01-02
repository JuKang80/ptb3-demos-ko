# Datapixx('GetVideoLine') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Datapixx-GetVideoLine
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Datapixx('GetVideoLine') — 최상단 비디오 래스터 라인 픽셀 읽기](../../docs/PsychHardware/Datapixx-GetVideoLine.md)

---

##### Psychtoolbox > Datapixx.{mex*} 하위 함수

```matlab
pixels = Datapixx('GetVideoLine' [, nPixels=HORIZONTAL_RESOLUTION]);
```

Datapixx 내부 비디오 수신기 라인 버퍼(line buffer)에서 로컬 호스트로 픽셀을 업로드합니다. 업로드되는 픽셀은 가장 최근 비디오 프레임의 최상단 래스터 라인(top raster line) 시작 부분에서 가져온 것입니다.

- `nPixels`: 업로드할 픽셀 수를 지정합니다. 기본값은 디스플레이의 수평 해상도입니다. `nPixels`가 디스플레이의 수평 해상도보다 크면, 반환되는 픽셀에는 수평 블랭킹 구간(horizontal blanking interval) 동안 수신된 디지털 비디오 데이터가 포함되며, 경우에 따라 다음 래스터 라인의 데이터까지 포함될 수 있습니다. 요청할 수 있는 최대 픽셀 수는 2048개입니다.
- `pixels`: 각 픽셀당 하나의 열(column), 그리고 빨강/초록/파랑(red/green/blue) 성분 각각에 대해 하나의 행(row)을 가지는 2차원 배열로 반환됩니다. 각 데이터 값은 부호 없는 8비트(8-bit unsigned) 픽셀 성분 값입니다.

`GetVideoLine`은 내부 라인 버퍼 쓰기와 비동기적으로(asynchronous) 동작한다는 점에 유의하십시오. 두 비디오 프레임 사이에 최상단 래스터 라인이 변경되고, 새 최상단 래스터 라인이 수신되는 도중에 `GetVideoLine`이 실행되면, 반환된 데이터에 이전 데이터와 새 데이터가 섞여 있을 수 있습니다.
