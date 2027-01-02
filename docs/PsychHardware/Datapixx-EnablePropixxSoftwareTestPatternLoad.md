# Datapixx('EnablePropixxSoftwareTestPatternLoad') — 비디오 입력 DRAM 직접 적재 켜기

> 📘 원문 번역본: [Datapixx('EnablePropixxSoftwareTestPatternLoad') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Datapixx-EnablePropixxSoftwareTestPatternLoad.md)

현재 들어오는 비디오 입력을 PROPixx DRAM에 직접 실어 이후 GCD 또는 T-Scope 모드로 재생할 수 있게 켜는 하위 명령입니다.

## 자주 쓰는 예시

```matlab
Datapixx('Open');
Datapixx('SetPropixxSoftwareTestPatternLoadPage', 0);
Datapixx('EnablePropixxSoftwareTestPatternLoad');  % 비디오 입력 DRAM 적재 켜기
Datapixx('RegWrRd');
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(추가 인자 없음)* | 명령 문자열 `'EnablePropixxSoftwareTestPatternLoad'`만 전달 | — |

## 주의할 점

- 적재할 DRAM 페이지 번호는 `SetPropixxSoftwareTestPatternLoadPage`로 먼저 지정합니다.
- 적재를 마치면 `DisablePropixxSoftwareTestPatternLoad`로 해제하며, 전체 절차는 `PROPixxGCDDemo.m`을 참고합니다.

---
<sub>출처: [psychtoolbox.org/docs/Datapixx-EnablePropixxSoftwareTestPatternLoad](https://psychtoolbox.org/docs/Datapixx-EnablePropixxSoftwareTestPatternLoad) · 확인: 2026-12-24 · 관련: [Datapixx](Datapixx.md), [Datapixx('DisablePropixxSoftwareTestPatternLoad')](Datapixx-DisablePropixxSoftwareTestPatternLoad.md), [Datapixx('SetPropixxSoftwareTestPatternLoadPage')](Datapixx-SetPropixxSoftwareTestPatternLoadPage.md), [Datapixx('RegWrRd')](Datapixx-RegWrRd.md)</sub>
