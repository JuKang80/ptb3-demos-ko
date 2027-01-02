# EyelinkUpdateDefaults — 변경한 EyeLink 기본값 구조체를 콜백에 반영

> 📘 원문 번역본: [EyelinkUpdateDefaults — 원문 충실 번역](../../docs-full-ko/PsychHardware/EyelinkUpdateDefaults.md)

`EyelinkInitDefaults`로 얻은 `el` 구조체의 설정을 수정한 뒤, 변경 사항을 EyeLink 디스플레이 콜백 함수에 전달합니다.

## 자주 쓰는 예시

```matlab
el = EyelinkInitDefaults(window);
el.backgroundcolour = BlackIndex(window);
el.calibrationtargetcolour = WhiteIndex(window);
EyelinkUpdateDefaults(el);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `el` | 필드를 수정한 EyeLink 기본값 구조체 | 필수 |

## 주의할 점

- `el`의 배경색·타깃색·비프음·콜백 설정 등을 바꾼 뒤 이 함수를 호출하지 않으면 `PsychEyelinkDispatchCallback`에 변경 내용이 반영되지 않습니다.
- 경로는 `Psychtoolbox/PsychHardware/EyelinkToolbox/EyelinkBasic/EyelinkUpdateDefaults.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/EyelinkUpdateDefaults](https://psychtoolbox.org/docs/EyelinkUpdateDefaults) · 확인: 2026-12-25 · 관련: [EyelinkInitDefaults](EyelinkInitDefaults.md), [EyelinkDoTrackerSetup](EyelinkDoTrackerSetup.md), [EyelinkDoDriftCorrection](EyelinkDoDriftCorrection.md)</sub>
