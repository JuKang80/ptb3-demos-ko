# HoritaTitler('ClearLine') — 자막기 지정 행 지우기

HORITA SCT-50 비디오 자막기 화면에서 지정한 행(1~9행)의 텍스트만 지웁니다.

## 자주 쓰는 예시

```matlab
HoritaTitler('ClearLine', 2);   % 2번 행 지우기
HoritaTitler('ClearLine');      % 기본값 1번 행 지우기
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `row` | 지울 행 번호(`1`~`9`, HORITA 화면은 총 9행) | `1` (첫 행) |

## 주의할 점

- HORITA 화면은 최대 9행이므로 `row`는 `9` 이하의 정수로 지정해야 합니다.

---
<sub>출처: [psychtoolbox.org/docs/HoritaTitler](https://psychtoolbox.org/docs/HoritaTitler) · 확인: 2026-12-25 · 관련: [HoritaTitler](HoritaTitler.md), [HoritaTitler('Clear')](HoritaTitler-Clear.md), [HoritaTitler('Write')](HoritaTitler-Write.md)</sub>
