# Datapixx('DisableAdcFreeRunning') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Datapixx-DisableAdcFreeRunning
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Datapixx('DisableAdcFreeRunning') — ADC 프리러닝 모드 끄기](../../docs/PsychHardware/Datapixx-DisableAdcFreeRunning.md)

---

##### Psychtoolbox > Datapixx.{mex*} 하위 함수

```matlab
Datapixx('DisableAdcFreeRunning');
```

아날로그-디지털 변환기(ADC)의 프리러닝 모드(free-running mode)를 비활성화합니다. 프리러닝 모드에서는 하드웨어 ADC 구성 요소가 시스템의 최대 가능 속도인 200 kHz로 연속 변환을 수행합니다. 프리러닝 모드가 아닐 때는 하드웨어 구성 요소가 ADC 스케줄에서 새 데이터 항목이 필요한 정확한 시점에만 변환을 시작합니다. 권장되는 사용법은 낮은 속도로 아날로그 입력을 모니터링하기 위해 `GetAdcVoltages`를 수동 호출할 때만 프리러닝 모드를 활성화하는 것입니다. 고속 아날로그 수집 스케줄을 실행할 때는 샘플링 어퍼처(sampling aperture)의 5마이크로초 불확실성을 제거하기 위해 프리러닝 모드를 비활성화하는 것이 바람직합니다.

예시는 `DatapixxAdc*Demo` 파일들을 참고하십시오.

### 관련 항목 (See also)

`EnableFreeRunning`, `GetAdcStatus`
