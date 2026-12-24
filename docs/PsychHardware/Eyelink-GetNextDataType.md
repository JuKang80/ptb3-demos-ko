# Eyelink('GetNextDataType') — 큐의 다음 항목 유형 확인

- 원문: https://psychtoolbox.org/docs/Eyelink-GetNextDataType
- 확인 날짜: 2026-12-23
- 번역 범위: 전문 (짧은 문서라 핵심 전부)

```matlab
type = Eyelink('GetNextDataType')
```

큐에 있는 다음 항목의 유형을 반환해요. 샘플이면 `SAMPLE_TYPE`, 항목이 없으면 0, 그 밖의 경우에는 이벤트 코드를 반환해요.

[역주] `SAMPLE_TYPE`의 숫자값은 원문에 없어 미확인이에요.
