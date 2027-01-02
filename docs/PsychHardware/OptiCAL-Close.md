# OptiCAL('Close') — OptiCAL 휘도계 연결 닫기

핸들로 지정한 CRS OptiCAL 휘도계 시리얼 연결을 닫습니다.

## 자주 쓰는 예시

```matlab
optHandle = OptiCAL('Open', '/dev/ttyS0');
lum = OptiCAL('Read', optHandle);
OptiCAL('Close', optHandle);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `handle` | `OptiCAL('Open')`이 반환한 double형 장치 핸들 | 필수 |

## 주의할 점

- 열려 있는 모든 OptiCAL 연결을 한 번에 닫으려면 `OptiCAL('CloseAll')`을 사용합니다.
- 함수 파일 위치는 `Psychtoolbox/PsychHardware/OptiCAL.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/OptiCAL](https://psychtoolbox.org/docs/OptiCAL) · 확인: 2026-12-26 · 관련: [OptiCAL](OptiCAL.md), [OptiCAL('Open')](OptiCAL-Open.md), [OptiCAL('Read')](OptiCAL-Read.md), [OptiCAL('CloseAll')](OptiCAL-CloseAll.md)</sub>
