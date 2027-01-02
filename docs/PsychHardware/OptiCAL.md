# OptiCAL — CRS OptiCAL 휘도계 인터페이스

> 📘 원문 번역본: [OptiCAL — 원문 충실 번역](../../docs-full-ko/PsychHardware/OptiCAL.md)

`IOPort`를 이용해 CRS OptiCAL 휘도계(luminance meter)의 연결, 휘도 측정, 종료를 제어하는 인터페이스 함수입니다.

## 자주 쓰는 예시

```matlab
optHandle = OptiCAL('Open', '/dev/ttyS0');
lum = OptiCAL('Read', optHandle);       % cd/m^2 단위 휘도 측정
OptiCAL('Close', optHandle);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `command` | 하위 명령(`'Open'`, `'Read'`, `'Close'`, `'CloseAll'`) | 필수 |
| `port` / `handle` | `'Open'`에는 시리얼 포트 경로 문자열, `'Read'`·`'Close'`에는 double 핸들 | `'CloseAll'` 시 불필요 |
| `handle` / `lum` *(반환)* | `'Open'`은 double 핸들, `'Read'`는 `cd/m^2` 단위 휘도 반환 | — |

## 주의할 점

- 시리얼 포트에 대한 읽기·쓰기 권한이 필요합니다(Ubuntu에서는 사용자를 `dialout` 그룹에 추가).
- USB-시리얼 어댑터 연결은 공식 테스트 대상에 포함되지 않았습니다.

---
<sub>출처: [psychtoolbox.org/docs/OptiCAL](https://psychtoolbox.org/docs/OptiCAL) · 확인: 2026-12-23 · 관련: [OptiCAL('Open')](OptiCAL-Open.md), [OptiCAL('Read')](OptiCAL-Read.md), [OptiCAL('Close')](OptiCAL-Close.md), [OptiCAL('CloseAll')](OptiCAL-CloseAll.md), [IOPort](IOPort.md)</sub>
