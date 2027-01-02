# HoritaTitler('Write') — 지정 위치에 텍스트·숫자 쓰기

HORITA SCT-50 비디오 자막기 화면(9행 20열)의 지정한 행·열 위치에 문자열이나 숫자를 출력합니다.

## 자주 쓰는 예시

```matlab
HoritaTitler('Write', 'TRIAL', 1, 1);
HoritaTitler('Write', 42, 1, 7);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `text` / `number` | 출력할 문자열(자동 대문자 변환) 또는 숫자(`mat2str`로 문자열 변환) | 지정 위치에 빈 공백 출력 |
| `row` | 출력할 행 번호(`1`~`9`) | `1` (첫 행) |
| `column` | 출력할 열 번호(`1`~`20`) | `1` (첫 열) |

## 주의할 점

- 전체 화면은 9행 20열(위치 번호 001~180)이며, 한 행의 길이를 넘는 텍스트는 자동으로 잘립니다.
- 현재 커서 위치에 이어서 쓰려면 `HoritaTitler('WriteCont')`을 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/HoritaTitler](https://psychtoolbox.org/docs/HoritaTitler) · 확인: 2026-12-25 · 관련: [HoritaTitler](HoritaTitler.md), [HoritaTitler('WriteCont')](HoritaTitler-WriteCont.md), [HoritaTitler('ClearLine')](HoritaTitler-ClearLine.md)</sub>
