# Datapixx('StartDinLog') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Datapixx-StartDinLog
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Datapixx('StartDinLog') — 디지털 입력 전이 로깅 시작](../../docs/PsychHardware/Datapixx-StartDinLog.md)

---

##### Psychtoolbox > Datapixx.{mex*} 하위 함수

```matlab
Datapixx('StartDinLog');
```

디지털 입력 비트 0부터 15까지의 전이(transition) 로깅을 시작합니다. 이는 디지털 입력의 상승 에지(rising edge)와 하강 에지(falling edge)를 기록하며, 버튼 박스(button box) 응답을 모니터링하는 가장 좋은 방법입니다. 전이가 감지될 때마다 로그는 해당 전이의 타임태그(timetag)와 디지털 입력의 새로운 상태를 담은 새 레코드를 수신합니다. 실제 하드웨어 로깅은 다음 `RegWr*` 명령에 의해 개시됩니다.

`StartDinLog`를 처음 호출하기 전에는 로그를 초기화하고 비우기 위해 반드시 `SetDinLog`를 먼저 호출해야 합니다. `SetDinLog`를 한 번 호출한 이후에는 `StartDinLog`와 `StopDinLog`를 여러 번 호출하여 로깅을 활성화하고 비활성화할 수 있습니다.

예시는 `DatapixxSimonGame`, `DatapixxDin*Demo` 파일들을 참고하십시오.

### 관련 항목 (See also)

`EnableDinDebounce`, `SetDinLog`, `StopDinLog`, `GetDinStatus`, `ReadDinLog`
