# HoritaTitler('DateSet') — 자막기 내부 날짜 설정

HORITA SCT-50 비디오 자막기의 날짜를 지정한 일·월·연도 또는 현재 MATLAB 시스템 시계 기준으로 설정합니다.

## 자주 쓰는 예시

```matlab
HoritaTitler('DateSet');                    % MATLAB clock 기준 자동 설정
HoritaTitler('DateSet', '02', '01', '27');  % 2자리 문자열로 직접 설정
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `day`, `month`, `year` | 각각 2자리 문자열로 지정하는 일·월·연도 | MATLAB `clock` 함수 기준 현재 날짜 |

## 주의할 점

- 일·월·연도를 지정할 때는 반드시 각각 2자리 문자열로 입력해야 합니다.
- 날짜 설정과 화면 배치 위치를 한 번에 지정하려면 `HoritaTitler('DatePosit')`을 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/HoritaTitler](https://psychtoolbox.org/docs/HoritaTitler) · 확인: 2026-12-25 · 관련: [HoritaTitler](HoritaTitler.md), [HoritaTitler('DatePosit')](HoritaTitler-DatePosit.md), [HoritaTitler('DateFormat')](HoritaTitler-DateFormat.md), [HoritaTitler('TimeSet')](HoritaTitler-TimeSet.md)</sub>
