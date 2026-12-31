# GetEchoString — 화면에 표시하며 키보드로 문자열 입력받기

> 📘 원문 번역본: [GetEchoString — 원문 충실 번역](../../docs-full-ko/PsychOneliners/GetEchoString.md)

온스크린 창에 안내 문구와 입력 문자를 실시간으로 표시하면서 `<return>` 또는 `<enter>` 키로 종료되는 문자열 입력을 받습니다.

## 자주 쓰는 예시

```matlab
textColor = WhiteIndex(window);
bgColor = BlackIndex(window);
[answer, terminatorChar] = GetEchoString(window, '이름 입력: ', 100, 100, textColor, bgColor);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `window` | 안내 문구와 입력 문자를 그릴 온스크린 창 핸들 | 필수 |
| `msg` | 화면에 표시할 안내 프롬프트 문자열 | 필수 |
| `x`, `y` | 안내 문자열을 그리기 시작할 좌표 | 필수 |
| `textColor` | 텍스트 색상 | 기본 텍스트 색상 |
| `bgColor` | 텍스트 배경색 (현재 알파 블렌딩 설정 영향 받음) | 투명 배경 |
| `useKbCheck` | `1`이면 `KbCheck`(`GetKbChar`), `0`이면 `GetChar` 기반으로 입력 수집 | `0` |
| `deviceIndex` | `useKbCheck == 1`일 때 입력받을 키보드 장치 인덱스 | 기본 키보드 |
| `untilTime` | `useKbCheck == 1`일 때 응답 마감 시각 (초과 시 빈 문자열 반환) | `inf` |
| `KbCheck args...` | `useKbCheck == 1`일 때 `GetKbChar`에 전달할 추가 선택 인자 | 없음 |

## 주의할 점

- Delete·Backspace 키로 마지막 문자를 지울 때 **`bgColor`를 지정하지 않으면 화면에서 오타가 시각적으로 지워지지 않으므로** 창 배경과 같은 `bgColor`를 지정합니다.
- `useKbCheck = 1`은 `GetChar`가 실패할 수 있는 환경에서도 안정적이지만 표준 영숫자와 일부 특수기호로 제한되며, 비-미국(non-US) 키보드 배열에서는 정상 동작하지 않을 수 있습니다.
- 숫자를 바로 수치로 받으려면 `GetEchoNumber`를 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/GetEchoString](https://psychtoolbox.org/docs/GetEchoString) · 확인: 2026-12-26 · 관련: [GetEchoNumber](GetEchoNumber.md), [GetChar](../PsychBasic/GetChar.md), [KbCheck](../PsychBasic/KbCheck.md)</sub>
