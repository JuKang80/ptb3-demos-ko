# Eyelink('NewFloatSampleAvailable') — 새 float 샘플이 있는지 확인

- 원문: https://psychtoolbox.org/docs/Eyelink-NewFloatSampleAvailable
- 확인 날짜: 2026-12-23
- 번역 범위: 전문 (짧은 문서라 핵심 전부)

```matlab
NewOrOld = Eyelink('NewFloatSampleAvailable')
```

새로운 float 샘플이 사용 가능한지 확인해요. 샘플이 없거나 오류가 있으면 -1, 기존 샘플이면 0, 새 샘플이면 1을 반환해요.
