# Screen('GetFlipInterval') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Screen-GetFlipInterval
> 확인 날짜: 2026-12-29
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Screen('GetFlipInterval') — 모니터 실측 Flip 간격(초) 조회](../../docs/Screen/GetFlipInterval.md)

---

##### Psychtoolbox > Screen.{mex*} 하위 함수

```matlab
[ monitorFlipInterval nrValidSamples stddev ] =Screen('GetFlipInterval', windowPtr [, nrSamples] [, stddev] [, timeout]);
```

지정한 온스크린 창의 모니터 플립 간격(monitor flip interval) 추정치를 반환합니다.

`"windowPtr"`는 정보를 반환할 온스크린 창의 핸들입니다.

`"nrSamples"`를 생략하면 이전 `GetFlipInterval` 호출에서 구한 추정 간격 또는 `Screen('OpenWindow', ...)` 실행 중 수행된 초기 보정(initial calibration) 값이 보고됩니다. `0`보다 큰 값으로 설정하면 PTB는 정확한 추정치를 계산하기 위한 측정 루프를 수행합니다. 이 루프는 최소 `nrSamples`개의 유효 샘플이 수집되고 측정값의 표준편차가 `"stddev"`초 미만이 될 때까지 실행됩니다. 어떤 이유로 측정이 수렴하지 않을 경우 `timeout`초 후에 측정을 중단하도록 타임아웃 값 `"timeout"`을 설정할 수 있습니다. 기본값은 `timeout` 10초, `stddev` 50마이크로초입니다.

PTB는 온스크린 창을 열 때 자동으로 최소 50개의 유효 샘플을 수집하여 표준편차 100마이크로초 미만을 달성하려고 시도하며, 최대 15초 후 타임아웃됩니다. 매우 높은 정밀도가 필요하다면 요구 수준에 맞는 값으로 이 루틴을 직접 호출하십시오.

반환되는 `monitorRefreshInterval`은 초(second) 단위이지만 서브밀리초(sub-millisecond) 정확도를 가집니다. 실제로 수집된 유효 샘플 수와 최종 표준편차도 함께 반환됩니다.

주의(CAUTION): 프레임 순차 스테레오(frame-sequential stereo, `OpenWindow`의 `stereomode=1` 또는 `11`)를 사용하는 경우, 여기서 보고되는 플립 간격은 모니터 리프레시 간격의 두 배가 될 수 있습니다. 또한 높은 디스플레이 해상도에서 높은 `multiSample` 수준의 안티앨리어싱(Anti-Aliasing)을 사용하는 경우, 그래픽 하드웨어가 단일 리프레시 간격 안에 모든 안티앨리어싱 연산을 수행할 수 없어 모니터 리프레시 간격의 두 배에 해당하는 플립 간격으로 전환될 수도 있습니다.

### 관련 항목 (See also)

[OpenWindow](OpenWindow.md), [Flip](Flip.md), `NominalFrameRate`
