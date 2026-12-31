# GetEchoNumber — 화면에 표시하며 키보드로 숫자 입력받기

> 📘 원문 번역본: [GetEchoNumber — 원문 충실 번역](../../docs-full-ko/PsychOneliners/GetEchoNumber.md)

온스크린 창에 안내 문구와 입력 문자를 표시하면서 참가자로부터 숫자를 입력받아 수치로 반환합니다. 공백이나 쉼표로 구분해 여러 숫자를 입력하면 열 벡터로 반환합니다.

## 자주 쓰는 예시

```matlab
textColor = WhiteIndex(window);
bgColor = BlackIndex(window);
participantId = GetEchoNumber(window, '참가자 번호: ', 100, 100, textColor, bgColor);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `window` | 안내 문구와 입력 내용을 그릴 온스크린 창 핸들 | 필수 |
| `msg` | 입력을 안내하는 문자열 | 필수 |
| `x`, `y` | 안내 문자열을 그리기 시작할 좌표 | 필수 |
| `textColor` | 텍스트 색상 | 기본 텍스트 색상 |
| `bgColor` | 텍스트 배경색 (현재 알파 블렌딩 설정 영향 받음) | 투명 배경 |
| `deviceIndex` | 입력을 받을 키보드 장치 인덱스 | 기본 키보드 |
| `untilTime` | 응답 마감 시각 (`ENTER` 미입력 시 빈 행렬 반환) | `inf` |
| `KbCheck args...` | 내부 `GetKbChar` 호출에 전달할 추가 선택 인자 | 없음 |

## 주의할 점

- `<return>` 또는 `<enter>` 키로 입력을 마치며, 내부적으로 `GetEchoString` 결과를 `str2num`으로 변환하고 `GetKbChar`(`KbCheck`)로 키 입력을 처리합니다.
- Delete·Backspace 키로 오타를 지울 때 **`bgColor`를 지정하지 않으면 화면에서 잘못 입력된 글자가 시각적으로 지워지지 않으므로** 창 배경과 같은 `bgColor`를 지정합니다.
- `untilTime`까지 `ENTER`를 누르지 않거나 유효한 숫자가 없으면 빈 행렬(`[]`)을 반환합니다.

---
<sub>출처: [psychtoolbox.org/docs/GetEchoNumber](https://psychtoolbox.org/docs/GetEchoNumber) · 확인: 2026-12-26 · 관련: [GetEchoString](GetEchoString.md), [KbCheck](../PsychBasic/KbCheck.md)</sub>
