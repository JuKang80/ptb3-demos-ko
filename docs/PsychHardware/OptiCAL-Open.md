# OptiCAL('Open') — CRS OptiCAL 휘도계 연결 열기

`IOPort` 시리얼 인터페이스를 통해 CRS OptiCAL 휘도계(luminance meter) 연결을 열고 장치 핸들을 반환합니다.

## 자주 쓰는 예시

```matlab
optHandle = OptiCAL('Open', '/dev/ttyS0');
lum = OptiCAL('Read', optHandle);
OptiCAL('Close', optHandle);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `port` | 시리얼 포트 장치 이름 문자열(예: `'/dev/ttyS0'`) | 필수 |
| `handle` *(반환)* | 후속 `Read`·`Close` 호출에 전달하는 double형 장치 핸들 | — |

## 주의할 점

- 시리얼 포트에 대한 읽기·쓰기 권한이 필요합니다(Ubuntu에서는 사용자를 `dialout` 그룹에 추가).
- USB-시리얼 어댑터 환경은 공식적으로 테스트되지 않았습니다.

---
<sub>출처: [psychtoolbox.org/docs/OptiCAL](https://psychtoolbox.org/docs/OptiCAL) · 확인: 2026-12-26 · 관련: [OptiCAL](OptiCAL.md), [OptiCAL('Read')](OptiCAL-Read.md), [OptiCAL('Close')](OptiCAL-Close.md), [IOPort](IOPort.md)</sub>
