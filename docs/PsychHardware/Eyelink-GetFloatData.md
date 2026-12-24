# Eyelink('GetFloatData') — 마지막 항목 복사

- 원문: https://psychtoolbox.org/docs/Eyelink-GetFloatData
- 확인 날짜: 2026-12-23
- 번역 범위: 전문 (짧은 문서라 핵심 전부)

```matlab
item = Eyelink('GetFloatData', type)
```

마지막 항목의 복사본을 만들어요. 유형(`type`)은 `Eyelink('GetNextDataType')`가 반환한 값을 넘겨야 해요. 복사한 항목을 반환해요.

[역주] 원문은 이 유형을 가져오는 명령을 `Eyelink('GetNextDatatype')`라고 적어, 실제 하위 명령 표기 `GetNextDataType`과 대소문자가 달라요.
