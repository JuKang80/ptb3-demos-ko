# Eyelink('EyeAvailable') — 사용 가능한 눈 데이터 확인

- 원문: https://psychtoolbox.org/docs/Eyelink-EyeAvailable
- 확인 날짜: 2026-12-23
- 번역 범위: 전문 (짧은 문서라 핵심 전부)

```matlab
eyeused = Eyelink('EyeAvailable')
```

어떤 눈 데이터가 사용 가능한지에 따라 0(`LEFT_EYE`), 1(`RIGHT_EYE`), 2(`BINOCULAR`) 중 하나를 반환해요. 사용 가능한 데이터가 없으면 -1을 반환해요. 이 값은 `STARTSAMPLES` 이벤트를 읽은 뒤에만 유효해요.

[역주] 원문은 "...none available.ONLY VALID AFTER STARTSAMPLES EVENT READ"처럼 마침표 뒤 공백 없이 이어져 있어요.
