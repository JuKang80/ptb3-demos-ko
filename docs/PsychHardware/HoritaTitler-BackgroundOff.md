# HoritaTitler('BackgroundOff') — 자막 텍스트 배경 끄기

HORITA SCT-50 비디오 자막기에 표시되는 텍스트의 배경 박스 표시를 끕니다.

## 자주 쓰는 예시

```matlab
HoritaTitler('BackgroundOff');
HoritaTitler('Write', 'TRIAL 01', 1, 1);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(인자 없음)* | 현재 대상 HORITA 장치의 텍스트 배경을 비활성화 | — |

## 주의할 점

- 호출 전에 `HoritaTitler('Open')`으로 시리얼 연결을 먼저 열어야 합니다.

---
<sub>출처: [psychtoolbox.org/docs/HoritaTitler](https://psychtoolbox.org/docs/HoritaTitler) · 확인: 2026-12-25 · 관련: [HoritaTitler](HoritaTitler.md), [HoritaTitler('BackgroundOn')](HoritaTitler-BackgroundOn.md), [HoritaTitler('Write')](HoritaTitler-Write.md)</sub>
