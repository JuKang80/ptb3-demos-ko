# PsychDataPixx('Verbosity') — 드라이버 디버그 출력 수준 조회·설정

`PsychDataPixx` 드라이버의 디버그·오류·경고 메시지 출력 상세도(`verbosity`)를 조회하거나 설정합니다.

## 자주 쓰는 예시

```matlab
oldVerbosity = PsychDataPixx('Verbosity', 2);   % 오류와 경고만 출력
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `verbosity` | 출력 수준(`0`=없음, `1`=오류만, `2`=경고 추가, `3`=정보 추가, `4`=매우 자세히) | 현재 수준 조회만 수행 |
| `oldverbosity` *(반환)* | 변경 전 출력 수준 | — |

## 주의할 점

- 평소에는 오류와 경고를 놓치지 않도록 `2` 이상을 유지하고, 상세 진단이 필요할 때만 `3`~`4`로 높입니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychDataPixx](https://psychtoolbox.org/docs/PsychDataPixx) · 확인: 2026-12-25 · 관련: [PsychDataPixx](PsychDataPixx.md), [PsychDataPixx('GetStatus')](PsychDataPixx-GetStatus.md), [PsychDataPixx('Open')](PsychDataPixx-Open.md)</sub>
