# HoritaTitler('DateFormat') — 자막 날짜 표시 형식 설정

HORITA SCT-50 비디오 자막기가 화면에 출력하는 날짜의 표시 형식을 60가지 코드 중 하나로 설정합니다.

## 자주 쓰는 예시

```matlab
HoritaTitler('DateOn');
HoritaTitler('DateFormat', '11');   % 예: 23/JUN/17
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `format` | 날짜 표시 형식 코드 문자열(총 60종: `'10'`=`23/06/17`, `'11'`=`23/JUN/17`, `'59'`=`23JUN17` 등) | `'10'` (`dd/mo/yy`) |

## 주의할 점

- 날짜를 화면에 표시하려면 `HoritaTitler('DateOn')`으로 날짜 표시를 켜야 합니다.

---
<sub>출처: [psychtoolbox.org/docs/HoritaTitler](https://psychtoolbox.org/docs/HoritaTitler) · 확인: 2026-12-25 · 관련: [HoritaTitler](HoritaTitler.md), [HoritaTitler('DateOn')](HoritaTitler-DateOn.md), [HoritaTitler('DateSet')](HoritaTitler-DateSet.md), [HoritaTitler('DatePosit')](HoritaTitler-DatePosit.md)</sub>
