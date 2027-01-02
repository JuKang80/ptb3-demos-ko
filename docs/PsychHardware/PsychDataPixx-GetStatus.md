# PsychDataPixx('GetStatus') — 드라이버 내부 상태 조회·대입

`PsychDataPixx` 드라이버의 전체 내부 상태를 구조체로 반환하며, 필요 시 새 상태 구조체를 직접 대입합니다.

## 자주 쓰는 예시

```matlab
driverStatus = PsychDataPixx('GetStatus');
disp(driverStatus);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `newstatus` | 드라이버에 덮어쓸 새 상태 구조체 | 현재 상태 조회만 수행 |
| `status` *(반환)* | 현재 드라이버 내부 상태 전체를 담은 MATLAB 구조체 | — |

## 주의할 점

- `newstatus`로 내부 상태를 직접 수정하면 드라이버 동작이 꼬일 수 있으므로 내부 구조를 정확히 파악한 경우에만 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychDataPixx](https://psychtoolbox.org/docs/PsychDataPixx) · 확인: 2026-12-25 · 관련: [PsychDataPixx](PsychDataPixx.md), [PsychDataPixx('Open')](PsychDataPixx-Open.md), [PsychDataPixx('Verbosity')](PsychDataPixx-Verbosity.md)</sub>
