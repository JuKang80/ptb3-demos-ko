# Eyelink('ReadFromTracker') — 트래커 변수 값을 텍스트로 읽기

- 원문: https://psychtoolbox.org/docs/Eyelink-ReadFromTracker
- 확인 날짜: 2026-12-23
- 번역 범위: 전문 (짧은 문서라 핵심 전부)

```matlab
[result, reply] = Eyelink('ReadFromTracker', VariableName);
```

읽어 올 텍스트 변수 이름 `VariableName`을 보내면, 트래커가 그 변수의 값을 텍스트 문자열로 돌려줘요. 마지막 읽기 요청에 대한 응답 텍스트를 반환해요. `result`의 의미는 원문에 적혀 있지 않아 미확인이에요.

[역주] Eyelink 메인 페이지에는 `[result, reply =]`로 적혀 있어 등호 위치가 이 페이지의 `[result, reply] =`와 달라요.
