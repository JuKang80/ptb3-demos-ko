# Datapixx('StopAllSchedules') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Datapixx-StopAllSchedules
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Datapixx('StopAllSchedules') — 모든 스케줄 일괄 중지](../../docs/PsychHardware/Datapixx-StopAllSchedules.md)

---

##### Psychtoolbox > Datapixx.{mex*} 하위 함수

```matlab
Datapixx('StopAllSchedules');
```

모든 DAC/ADC/DOUT/DIN/AUD/AUX/MIC 스케줄 실행을 중지합니다. 실행 중인 모든 스케줄은 다음 `RegWr*` 명령에 의해 종료됩니다.

### 관련 항목 (See also)

`StartDacSchedule`, `StopDacSchedule`
