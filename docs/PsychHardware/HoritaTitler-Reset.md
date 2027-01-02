# HoritaTitler('Reset') — HORITA 자막기 전체 초기화

HORITA SCT-50 비디오 자막기를 리셋해 모든 내부 변수와 설정을 출고 기본값으로 되돌립니다.

## 자주 쓰는 예시

```matlab
HoritaTitler('Open');
HoritaTitler('Reset');
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(인자 없음)* | HORITA SCT-50의 모든 변수 데이터를 기본값으로 초기화 | — |

## 주의할 점

- 리셋 완료까지 약 300ms가 소요되므로, 실험 시행 루프 내부가 아니라 시작·초기화 단계에서 호출합니다.

---
<sub>출처: [psychtoolbox.org/docs/HoritaTitler](https://psychtoolbox.org/docs/HoritaTitler) · 확인: 2026-12-25 · 관련: [HoritaTitler](HoritaTitler.md), [HoritaTitler('Clear')](HoritaTitler-Clear.md), [HoritaTitler('Open')](HoritaTitler-Open.md)</sub>
