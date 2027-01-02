# HoritaTitler('DatePosit') — 자막 날짜 설정 및 표시 위치 지정

HORITA SCT-50 비디오 자막기에 날짜 값을 설정하고 화면의 지정한 행·열 위치에 배치합니다.

## 자주 쓰는 예시

```matlab
HoritaTitler('DateOn');
HoritaTitler('DatePosit', 1, 1, '02', '01', '27');
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `row`, `column` | 날짜를 배치할 행(`1`~`9`)과 열(`1`~`20`) 번호 | `1`행 `1`열 |
| `day`, `month`, `year` | 각각 2자리 문자열로 된 일·월·연도 | MATLAB `clock` 함수 기준 현재 날짜 |

## 주의할 점

- 호출하기 전에 `HoritaTitler('DateOn')`으로 날짜 표시가 켜져 있어야 합니다.
- `day`, `month`, `year`를 직접 넘길 때는 반드시 각각 2자리 문자열(예: `'05'`)로 전달합니다.

---
<sub>출처: [psychtoolbox.org/docs/HoritaTitler](https://psychtoolbox.org/docs/HoritaTitler) · 확인: 2026-12-25 · 관련: [HoritaTitler](HoritaTitler.md), [HoritaTitler('DateOn')](HoritaTitler-DateOn.md), [HoritaTitler('DateSet')](HoritaTitler-DateSet.md), [HoritaTitler('DateFormat')](HoritaTitler-DateFormat.md)</sub>
