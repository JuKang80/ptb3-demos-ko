# HoritaTitler('WriteCont') — 현재 커서 위치에 이어서 쓰기

HORITA SCT-50 비디오 자막기의 현재 커서 위치에 문자열이나 숫자를 연속으로 출력합니다.

## 자주 쓰는 예시

```matlab
HoritaTitler('Write', 'TRIAL ', 1, 1);
HoritaTitler('WriteCont', 15);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `text` / `number` | 현재 커서 위치에 이어 쓸 문자열 또는 숫자(`mat2str`로 문자열 변환) | 현재 위치에 빈 공백 출력 |

## 주의할 점

- 특정 행·열 위치를 지정해 출력하려면 `HoritaTitler('Write')`를 먼저 호출합니다.

---
<sub>출처: [psychtoolbox.org/docs/HoritaTitler](https://psychtoolbox.org/docs/HoritaTitler) · 확인: 2026-12-25 · 관련: [HoritaTitler](HoritaTitler.md), [HoritaTitler('Write')](HoritaTitler-Write.md), [HoritaTitler('ClearLine')](HoritaTitler-ClearLine.md)</sub>
