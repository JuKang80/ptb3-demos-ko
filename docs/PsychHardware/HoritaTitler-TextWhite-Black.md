# HoritaTitler('TextWhite') (검은색 텍스트 항목) — 자막 텍스트 검은색 설정

HORITA SCT-50 비디오 자막기에서 출력 텍스트 색상을 검은색으로 전환하는 명령 항목입니다.

## 자주 쓰는 예시

```matlab
HoritaTitler('BackgroundOn');
HoritaTitler('Write', 'TRIAL 01', 1, 1);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(인자 없음)* | 자막기 텍스트 색상을 검은색으로 설정 | — |

## 주의할 점

- 공식 문서의 하위 명령 목록에는 흰색 텍스트 명령과 동일한 `'TextWhite'` 이름으로 중복 기재되어 있으므로, 검은색 텍스트 전환이 필요할 때는 설치된 `HoritaTitler.m` 소스의 실제 `switch` 분기 이름을 직접 확인합니다.

---
<sub>출처: [psychtoolbox.org/docs/HoritaTitler](https://psychtoolbox.org/docs/HoritaTitler) · 확인: 2026-12-25 · 관련: [HoritaTitler](HoritaTitler.md), [HoritaTitler('TextWhite')](HoritaTitler-TextWhite.md), [HoritaTitler('BackgroundOn')](HoritaTitler-BackgroundOn.md)</sub>
