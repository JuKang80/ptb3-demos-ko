# HoritaTitler('TimeSet') — 자막기 내부 시간 설정

HORITA SCT-50 비디오 자막기의 시계를 지정한 시·분·초 또는 현재 MATLAB 시스템 시계 기준으로 맞춥니다.

## 자주 쓰는 예시

```matlab
HoritaTitler('TimeSet');                    % MATLAB clock 기준 자동 설정
HoritaTitler('TimeSet', '14', '30', '00');  % 2자리 문자열로 직접 설정
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `hour`, `minute`, `second` | 각각 2자리 문자열로 지정하는 시·분·초 | MATLAB `clock` 함수 기준 현재 시각 |

## 주의할 점

- 시·분·초를 직접 전달할 때는 반드시 각각 2자리 문자열로 입력해야 합니다.
- 시간 설정과 표시 위치를 한 번에 지정하려면 `HoritaTitler('TimePosit')`을 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/HoritaTitler](https://psychtoolbox.org/docs/HoritaTitler) · 확인: 2026-12-25 · 관련: [HoritaTitler](HoritaTitler.md), [HoritaTitler('TimePosit')](HoritaTitler-TimePosit.md), [HoritaTitler('TimeFormat')](HoritaTitler-TimeFormat.md), [HoritaTitler('DateSet')](HoritaTitler-DateSet.md)</sub>
