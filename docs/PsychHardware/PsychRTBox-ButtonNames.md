# PsychRTBox('ButtonNames') — 버튼 4개의 이름 조회·지정

RTBox 응답 버튼 4개에 부여된 이벤트 이름 목록을 조회하거나 사용자 지정 문자열 4개로 변경하는 명령입니다.

## 자주 쓰는 예시

```matlab
oldNames = PsychRTBox('ButtonNames', boxHandle, {'left', 'down', 'up', 'right'});
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `handle` | RTBox 장치 핸들 | 열린 단일 박스 사용 |
| `newNames` | 서로 다른 버튼 이름 문자열 4개로 구성된 셀 배열 | 현재 이름 목록만 조회 |

## 주의할 점

- 기본 누름 이름은 `{'1', '2', '3', '4'}`이며, 버튼 뗌 이벤트 이름에는 각 이름 뒤에 `'up'`이 자동 결합됩니다(예: `'leftup'`).
- 4개 버튼 이름은 모두 서로 달라야 하며 중복 이름은 허용되지 않습니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychRTBox](https://psychtoolbox.org/docs/PsychRTBox) · 확인: 2026-12-25 · 관련: [PsychRTBox](PsychRTBox.md), [PsychRTBox('GetSecs')](PsychRTBox-GetSecs.md), [PsychRTBox('ButtonDown')](PsychRTBox-ButtonDown.md)</sub>
