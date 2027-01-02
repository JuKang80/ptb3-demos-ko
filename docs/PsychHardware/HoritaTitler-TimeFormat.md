# HoritaTitler('TimeFormat') — 자막 시간 표시 형식 설정

HORITA SCT-50 비디오 자막기가 화면에 출력하는 시간의 표시 형식을 36가지 코드 중 하나로 지정합니다.

## 자주 쓰는 예시

```matlab
HoritaTitler('TimeOn');
HoritaTitler('TimeFormat', '03');   % hh:mm:ss.ms 형식
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `format` | 시간 표시 형식 코드 문자열(총 36종: `'02'`=`hh:mm:ss`, `'03'`=`hh:mm:ss.ms`, `'05'`=`hh:mm:ss AM` 등) | `'05'` (`hh:mm:ss AM`) |

## 주의할 점

- 시간을 화면에 표시하려면 `HoritaTitler('TimeOn')`으로 시간 표시를 먼저 켜야 합니다.

---
<sub>출처: [psychtoolbox.org/docs/HoritaTitler](https://psychtoolbox.org/docs/HoritaTitler) · 확인: 2026-12-25 · 관련: [HoritaTitler](HoritaTitler.md), [HoritaTitler('TimeOn')](HoritaTitler-TimeOn.md), [HoritaTitler('TimeSet')](HoritaTitler-TimeSet.md), [HoritaTitler('TimePosit')](HoritaTitler-TimePosit.md)</sub>
