# HoritaTitler('TimePosit') — 자막 시간 설정 및 표시 위치 지정

HORITA SCT-50 비디오 자막기에 시간 값을 설정하고 화면의 지정한 행·열 위치에 배치합니다.

## 자주 쓰는 예시

```matlab
HoritaTitler('TimeOn');
HoritaTitler('TimePosit', 1, 10, '14', '30', '00');
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `row`, `column` | 시간을 배치할 행(`1`~`9`)과 열(`1`~`20`) 번호 | `1`행 `1`열 |
| `hour`, `minute`, `second` | 각각 2자리 문자열로 된 시·분·초 | MATLAB `clock` 함수 기준 현재 시각 |

## 주의할 점

- 위치를 지정하기 전에 `HoritaTitler('TimeOn')`으로 시간 표시가 켜져 있어야 합니다.
- `hour`, `minute`, `second`를 직접 지정할 때는 반드시 각각 2자리 문자열(예: `'09'`)로 입력합니다.

---
<sub>출처: [psychtoolbox.org/docs/HoritaTitler](https://psychtoolbox.org/docs/HoritaTitler) · 확인: 2026-12-25 · 관련: [HoritaTitler](HoritaTitler.md), [HoritaTitler('TimeOn')](HoritaTitler-TimeOn.md), [HoritaTitler('TimeSet')](HoritaTitler-TimeSet.md), [HoritaTitler('TimeFormat')](HoritaTitler-TimeFormat.md)</sub>
