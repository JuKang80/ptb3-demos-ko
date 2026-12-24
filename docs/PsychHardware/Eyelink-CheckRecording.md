# Eyelink('CheckRecording') — 기록 중인지 확인

- 원문: https://psychtoolbox.org/docs/Eyelink-CheckRecording
- 확인 날짜: 2026-12-23
- 번역 범위: 전문 (짧은 문서라 핵심 전부)

```matlab
error = Eyelink('CheckRecording')
```

기록 중인지 확인하고, 기록 중이 아니면 오류를 보고해요. 기록이 중단된 경우에는 `record_abort_hide()`도 호출해요. 기록이 진행 중이면 0을 반환해요. 링크가 끊겼으면 `ABORT_EXPT`를 반환해요. 시행이 중단되면 기록 중단 메뉴를 처리해요. 그 밖의 기록 중이 아닌 상태에서는 `TRIAL_ERROR`를 반환해요.

[역주] 원문의 "Handles recors abort menu"에서 `recors`는 `records`의 오타로 보여요. `ABORT_EXPT`와 `TRIAL_ERROR`의 숫자값은 원문에 없어 미확인이에요.
