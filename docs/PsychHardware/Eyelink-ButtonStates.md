# Eyelink('ButtonStates') — 모든 버튼의 현재 상태 읽기

- 원문: https://psychtoolbox.org/docs/Eyelink-ButtonStates
- 확인 날짜: 2026-12-23
- 번역 범위: 전문 (짧은 문서라 핵심 전부)

```matlab
result = Eyelink('ButtonStates')
```

현재 알려진 모든 버튼의 상태를 읽어요. 반환값의 비트는 해당 버튼이 눌려 있으면 1로 설정돼요. 최하위 비트(LSB)가 버튼 1, 최상위 비트(MSB)가 버튼 16이며, 현재는 버튼 8개만 사용할 수 있어요.

같이 보기: `SendKeyButton`
