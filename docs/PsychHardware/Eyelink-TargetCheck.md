# Eyelink('TargetCheck') — 목표 위치 확인

- 원문: https://psychtoolbox.org/docs/Eyelink-TargetCheck
- 확인 날짜: 2026-12-23
- 번역 범위: 전문 (짧은 문서라 핵심 전부)

```matlab
[result, tx, ty] = Eyelink('TargetCheck')
```

목표의 픽셀 X, Y 좌표를 가져와요. 목표가 보이면 1을, 보이지 않으면 0을 반환해요.

[역주] 원문은 1/0 반환이 `result`인지 명시하지 않아요. 호출 구문의 첫 반환값이 `result`라 그렇게 읽히지만 미확인이에요. `tx`, `ty`가 목표가 보이지 않을 때도 유효한지도 원문에 없어 미확인이에요.
