# Eyelink('CalResult') — 교정·드리프트 보정 완료 여부 확인

- 원문: https://psychtoolbox.org/docs/Eyelink-CalResult
- 확인 날짜: 2026-12-23
- 번역 범위: 전문 (짧은 문서라 핵심 전부, 상수 숫자값 미확인)

```matlab
result = Eyelink('CalResult')
```

드리프트 보정이나 교정(calibration)이 끝났는지 확인해요. 반환값은 OK_RESULT, ABORT_RESULT, NO_REPLY 중 하나예요. 결과를 읽으면 NO_REPLY로 초기화돼요. 각 상수의 숫자값은 원문에 적혀 있지 않아 미확인이에요.
