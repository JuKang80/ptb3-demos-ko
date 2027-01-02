# Eyelink('ButtonStates') — 트래커 버튼 현재 상태 읽기

> 📘 원문 번역본: [Eyelink('ButtonStates') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Eyelink-ButtonStates.md)

EyeLink 트래커에 연결된 모든 버튼의 현재 눌림 상태를 비트마스크 정수로 읽습니다.

## 자주 쓰는 예시

```matlab
buttonMask = Eyelink('ButtonStates');         % 전체 버튼 비트마스크 읽기
isButton1Pressed = bitget(buttonMask, 1);     % 1번 버튼(LSB) 눌림 확인
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `result` *(반환)* | 버튼 눌림 상태 비트마스크(눌린 버튼 비트가 `1`, LSB=버튼 1, MSB=버튼 16) | — |

## 주의할 점

- 16비트 중 최하위 비트(LSB)가 버튼 1, 최상위 비트(MSB)가 버튼 16에 대응하며, 현재는 8개 버튼만 사용할 수 있습니다.
- 호스트에서 키·버튼 이벤트를 트래커로 전달할 때는 `Eyelink('SendKeyButton')`을 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/Eyelink-ButtonStates](https://psychtoolbox.org/docs/Eyelink-ButtonStates) · 확인: 2026-12-23 · 관련: [Eyelink](Eyelink.md), [Eyelink('SendKeyButton')](Eyelink-SendKeyButton.md)</sub>
