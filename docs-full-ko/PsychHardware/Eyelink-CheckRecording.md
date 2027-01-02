# Eyelink('CheckRecording') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Eyelink-CheckRecording
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Eyelink('CheckRecording') — 시선 기록 진행 상태 확인](../../docs/PsychHardware/Eyelink-CheckRecording.md)

---

##### Psychtoolbox > Eyelink.{mex*} 하위 함수

```matlab
error = Eyelink('CheckRecording')
```

현재 기록 중인지 확인합니다. 기록 중이 아니면 오류를 보고합니다. 기록이 중단된 경우 `record_abort_hide()`도 함께 호출합니다. 기록이 진행 중이면 `0`을 반환합니다. 링크 연결이 끊어진 경우 `ABORT_EXPT`를 반환합니다. 시행(trial)이 중단된 경우 기록 중단 메뉴를 처리합니다. 그 밖의 비기록 상태이면 `TRIAL_ERROR`를 반환합니다.
