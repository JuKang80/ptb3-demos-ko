# OptiCAL('Read') — OptiCAL 휘도 측정값 읽기

열려 있는 CRS OptiCAL 휘도계에서 현재 휘도(luminance)를 `cd/m^2` 단위로 읽어 반환합니다.

## 자주 쓰는 예시

```matlab
optHandle = OptiCAL('Open', '/dev/ttyS0');
lum = OptiCAL('Read', optHandle);
fprintf('현재 휘도: %.2f cd/m^2\n', lum);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `handle` | `OptiCAL('Open', port)`로 얻은 double형 장치 핸들 | 필수 |
| `lum` *(반환)* | 측정된 휘도 값(`cd/m^2` 단위) | — |

## 주의할 점

- 호출 전에 반드시 `OptiCAL('Open', port)`로 시리얼 연결을 열어 두어야 합니다.
- 측정이 끝나면 `OptiCAL('Close', handle)` 또는 `OptiCAL('CloseAll')`로 포트를 닫습니다.

---
<sub>출처: [psychtoolbox.org/docs/OptiCAL](https://psychtoolbox.org/docs/OptiCAL) · 확인: 2026-12-26 · 관련: [OptiCAL](OptiCAL.md), [OptiCAL('Open')](OptiCAL-Open.md), [OptiCAL('Close')](OptiCAL-Close.md)</sub>
