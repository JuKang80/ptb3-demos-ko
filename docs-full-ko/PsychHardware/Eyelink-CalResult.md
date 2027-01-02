# Eyelink('CalResult') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Eyelink-CalResult
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Eyelink('CalResult') — 교정·드리프트 보정 완료 여부 확인](../../docs/PsychHardware/Eyelink-CalResult.md)

---

##### Psychtoolbox > Eyelink.{mex*} 하위 함수

```matlab
result = Eyelink('CalResult')
```

드리프트 보정(Drift correction)이나 Calibration(교정)이 완료되었는지 확인합니다. `OK_RESULT`, `ABORT_RESULT`, `NO_REPLY` 중 하나를 반환합니다. 결과를 읽으면 상태가 `NO_REPLY`로 초기화됩니다.
