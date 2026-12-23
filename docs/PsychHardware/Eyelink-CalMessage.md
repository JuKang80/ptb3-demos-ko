# Eyelink('CalMessage') — 보정 결과 메시지

- 원문: https://psychtoolbox.org/docs/Eyelink-CalMessage
- 확인 날짜: 2026-12-23
- 번역 범위: 전문 (짧은 문서라 핵심 전부)

```matlab
[result, messageString] = Eyelink('CalMessage');
```

마지막 보정, 검증(validation), 또는 드리프트 보정 결과에 붙은 `messageString` 텍스트를 반환해요. 이 텍스트는 보통 오류나 그 밖의 통계값을 알려 줘요.

[역주] 반환값 `result`의 의미는 원문에 없어 미확인이에요. Eyelink 메인 페이지의 호출 구문은 `[result, messageString =]`로 적혀 있어 이 페이지의 `[result, messageString] =`와 표기가 달라요. 이 페이지 표기를 따랐어요.
