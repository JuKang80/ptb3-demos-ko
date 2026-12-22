# Screen('GetFlipInterval')

- **원문 URL**: https://psychtoolbox.org/docs/Screen-GetFlipInterval
- **확인 날짜**: 2026-12-22
- **번역 범위**: 공식 `Screen('GetFlipInterval')` 문서 전체 요약·재구성 (호출 문법, 캐시 값 조회 vs 재측정 루프, 초기 보정 기본값, 반환값 및 정밀도, 스테레오·안티앨리어싱 시 2배 간격 주의사항). 단, `nrSamples`가 `0` 이하일 때의 동작과 타임아웃 발생 시 경고 출력 여부는 원문 미기재(`미확인`).

## 개요

`Screen('GetFlipInterval')`은 지정한 **온스크린 창**(`windowPtr`)의 모니터 `Flip` 간격(monitor flip interval) 추정치를 초(second) 단위로 반환합니다.

```matlab
[ monitorFlipInterval nrValidSamples stddev ] =Screen('GetFlipInterval', windowPtr [, nrSamples] [, stddev] [, timeout]);
```

## 인자 및 측정 동작

| 인자 | 기본값 | 설명 |
|---|---|---|
| `windowPtr` | (필수) | 정보를 조회할 **온스크린 창** 핸들 |
| `nrSamples` | 생략 시 재측정 안 함 | 생략하면 이전 `GetFlipInterval` 호출 결과나 `Screen('OpenWindow', ...)` 시 수행된 초기 보정 값을 그대로 반환. `0`보다 큰 값을 지정하면 측정 루프를 새로 수행 |
| `stddev` | `50` 마이크로초 (`50 microseconds`) | 측정 루프 수렴 목표로 삼는 표준편차 상한(초 단위) |
| `timeout` | `10`초 (`10 seconds`) | 측정이 수렴하지 않을 때 루프를 중단하는 최대 대기 시간(초 단위) |

- 원문 그대로: `nrSamples`가 `0`보다 큰 값(`greater zero`)으로 설정되면, 최소 `nrSamples`개의 유효 표본이 수집되고 측정 표준편차가 `stddev`초 미만으로 떨어질 때까지(또는 `timeout`초가 경과할 때까지) 측정 루프를 반복합니다.
  - **[역주]** 원문에 `"greater zero"`로 표기되어 있으나 문법적으로는 `"greater than zero"`가 맞습니다.
- **초기 자동 보정 (`Screen('OpenWindow')`)**: 온스크린 창을 열 때 PTB가 자동으로 최소 **`50`개**의 유효 표본을 수집해 표준편차 **`100`마이크로초(`100 microseconds`)** 미만 달성을 시도하며, 최대 **`15`초(`15 seconds`)** 후 타임아웃합니다. 매우 높은 정밀도가 필요하다면 원하는 `nrSamples`·`stddev`·`timeout` 값을 지정해 `Screen('GetFlipInterval')`을 직접 호출합니다.

## 반환값 및 정밀도

- 원문 그대로: 첫 번째 반환값(`monitorRefreshInterval`)은 초 단위이며 **1밀리초 미만(sub-millisecond)** 수준의 정확도를 가집니다. 실제로 수집된 유효 표본 수(`nrValidSamples`)와 최종 표준편차(`stddev`)도 함께 반환됩니다.
  - **[역주]** (1) 문법 시그니처에서는 첫 번째 반환값이 `monitorFlipInterval`인데 본문에서는 `monitorRefreshInterval`로 표기했습니다. 바로 아래 주의사항에서도 실제 `Flip` 간격과 모니터 화면 갱신 간격(주사율(refresh rate)의 역수)이 다를 수 있음을 구분하고 있으므로, 시그니처의 `monitorFlipInterval`이 정확한 의미입니다. (2) 원문 `"The real number of valid samples taken and the final standard deviation is returned as well."`에서 복수 주어에 단수 동사 `is`가 쓰였습니다.

## 주의사항 (CAUTION)

- **프레임 순차 스테레오(frame-sequential stereo)**: 원문 그대로 `stereomode=1/11 in OpenWindow))`를 사용하는 경우, 이 함수가 보고하는 `Flip` 간격은 모니터 화면 갱신 간격(주사율(refresh rate)의 역수)의 **2배**가 될 수 있습니다.
  - **[역주]** 원문에 `"in OpenWindow))"`으로 닫는 괄호 `)`가 하나 중복되어 있습니다.
- **고배율 안티앨리어싱 + 고해상도**: 높은 디스플레이 해상도에서 `multiSample` 수준이 큰 안티앨리어싱을 사용하면 그래픽 하드웨어가 단일 갱신 간격 안에 모든 안티앨리어싱 연산을 끝내지 못해, `Flip` 간격이 모니터 화면 갱신 간격의 **2배**로 전환될 수 있습니다.

## 원문 미확인 사항

- `nrSamples`에 `0` 또는 음수를 명시적으로 전달했을 때의 동작: `미확인`
- 반환값 `stddev`의 명시적 단위 및 `timeout` 초과 시 경고/오류 발생 여부: `미확인`
- `SkipSyncTests` 등으로 초기 보정이 생략된 창에서의 반환값 동작: `미확인`

## 관련 함수

- `OpenWindow`, `Flip`, `NominalFrameRate`
