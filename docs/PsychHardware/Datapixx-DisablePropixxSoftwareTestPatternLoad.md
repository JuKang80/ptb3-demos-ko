# Datapixx('DisablePropixxSoftwareTestPatternLoad') — PROPixx 비디오 입력 DRAM 직접 적재 끄기

> 📘 원문 번역본: [Datapixx('DisablePropixxSoftwareTestPatternLoad') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Datapixx-DisablePropixxSoftwareTestPatternLoad.md)

현재 비디오 입력을 PROPixx 내부 DRAM에 직접 실어 GCD·T-Scope 모드로 재생하는 테스트 패턴 적재 모드를 끄는 하위 명령입니다.

## 자주 쓰는 예시

```matlab
Datapixx('Open');
Datapixx('DisablePropixxSoftwareTestPatternLoad');  % 비디오 입력 DRAM 적재 종료
Datapixx('RegWrRd');
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(추가 인자 없음)* | 명령 문자열 `'DisablePropixxSoftwareTestPatternLoad'`만 전달 | — |

## 주의할 점

- `SetPropixxSoftwareTestPatternLoadPage`와 `EnablePropixxSoftwareTestPatternLoad`로 DRAM 페이지 적재를 마친 뒤 이 명령으로 적재 모드를 종료합니다.
- 전체 사용 순서는 `PROPixxGCDDemo.m` 예제를 참고합니다.

---
<sub>출처: [psychtoolbox.org/docs/Datapixx-DisablePropixxSoftwareTestPatternLoad](https://psychtoolbox.org/docs/Datapixx-DisablePropixxSoftwareTestPatternLoad) · 확인: 2026-12-24 · 관련: [Datapixx](Datapixx.md), [Datapixx('EnablePropixxSoftwareTestPatternLoad')](Datapixx-EnablePropixxSoftwareTestPatternLoad.md), [Datapixx('SetPropixxSoftwareTestPatternLoadPage')](Datapixx-SetPropixxSoftwareTestPatternLoadPage.md), [Datapixx('RegWrRd')](Datapixx-RegWrRd.md)</sub>
