# Datapixx('EnableDoutButtonSchedules') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Datapixx-EnableDoutButtonSchedules
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Datapixx('EnableDoutButtonSchedules') — 버튼 입력으로 디지털 출력 스케줄 자동 시작](../../docs/PsychHardware/Datapixx-EnableDoutButtonSchedules.md)

---

##### Psychtoolbox > Datapixx.{mex*} 하위 함수

```matlab
Datapixx('EnableDoutButtonSchedules, [mode = 0]');
```

일반적으로 디지털 출력 스케줄은 `StartDoutSchedule` 호출을 통해 시작됩니다. `EnableDoutButtonSchedules`는 디지털 입력 중 하나에서 하강 에지(falling edge)가 감지될 때마다 DATAPixx가 자동으로 디지털 출력 스케줄을 시작하도록 합니다. 16개의 서로 다른 버튼 입력(`DIN0`–`DIN15`)에서의 전환은 16개의 서로 다른 스케줄을 시작합니다. `DIN0`에서의 전환은 `SetDoutSchedule` 호출에서 지정한 스케줄 버퍼를 사용합니다. `DIN1`–`DIN15`에서의 전환은 4 kB 단위로 증가하는 상위 주소 버퍼를 자동으로 사용합니다.

`mode`는 표준 구성에서는 `0`, MRI 구성에서는 `1`이어야 합니다.

### 관련 항목 (See also)

`DisableDoutButtonSchedules`, `GetDoutStatus`
