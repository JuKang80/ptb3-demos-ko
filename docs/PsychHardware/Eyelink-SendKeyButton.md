# Eyelink('SendKeyButton') — 키·버튼 상태 변화를 트래커에 전송

> 📘 원문 번역본: [Eyelink('SendKeyButton') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Eyelink-SendKeyButton.md)

Display PC에서 발생한 키보드 또는 버튼의 누름·뗌 상태 변화를 EyeLink 트래커로 전달합니다.

## 자주 쓰는 예시

```matlab
result = Eyelink('SendKeyButton', el.KB_BUTTON, buttonNum, el.KB_PRESS);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `code` | 키·버튼 이벤트 코드(`KB_BUTTON` 등) | 필수 |
| `mods` | 버튼 번호 또는 수정자(modifier) 값 | 필수 |
| `state` | 키·버튼 상태(`KB_PRESS`, `KB_RELEASE`, `KB_REPEAT`) | 필수 |
| `result` *(반환)* | 전송 결과(`OK_RESULT` 또는 `LINK_TERMINATED_RESULT`, 선택 반환값) | — |

## 주의할 점

- 트래커 셋업·캘리브레이션 중 키 입력을 원격으로 제어할 때 주로 사용합니다.
- 일반 트래커 설정 흐름에서는 `EyelinkDoTrackerSetup`과 `EyelinkGetKey`가 키 처리를 대신합니다.

---
<sub>출처: [psychtoolbox.org/docs/Eyelink-SendKeyButton](https://psychtoolbox.org/docs/Eyelink-SendKeyButton) · 확인: 2026-12-23 · 관련: [Eyelink](Eyelink.md), [Eyelink('ButtonStates')](Eyelink-ButtonStates.md), [EyelinkGetKey](EyelinkGetKey.md), [EyelinkDoTrackerSetup](EyelinkDoTrackerSetup.md)</sub>
