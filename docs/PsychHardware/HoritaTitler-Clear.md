# HoritaTitler('Clear') — 자막기 화면 전체 지우기

HORITA SCT-50 비디오 자막기의 화면 전체(9행 20열)에 표시된 텍스트를 모두 지웁니다.

## 자주 쓰는 예시

```matlab
HoritaTitler('Clear');
HoritaTitler('Write', 'NEXT TRIAL', 1, 1);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(인자 없음)* | 자막기 화면 전체를 지움 | — |

## 주의할 점

- 화면을 완전히 지우는 데 약 100ms가 소요되므로, 짧은 시간 간격이 중요한 루프에서는 한 줄만 지우는 `HoritaTitler('ClearLine')`을 고려합니다.

---
<sub>출처: [psychtoolbox.org/docs/HoritaTitler](https://psychtoolbox.org/docs/HoritaTitler) · 확인: 2026-12-25 · 관련: [HoritaTitler](HoritaTitler.md), [HoritaTitler('ClearLine')](HoritaTitler-ClearLine.md), [HoritaTitler('Reset')](HoritaTitler-Reset.md)</sub>
