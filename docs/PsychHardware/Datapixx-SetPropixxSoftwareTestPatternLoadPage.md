# Datapixx('SetPropixxSoftwareTestPatternLoadPage') — 테스트 패턴을 실을 페이지 정하기

> 📘 원문 번역본: [Datapixx('SetPropixxSoftwareTestPatternLoadPage') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Datapixx-SetPropixxSoftwareTestPatternLoadPage.md)

테스트 패턴을 DRAM에 직접 실을 현재 대상 페이지를 설정합니다.

## 자주 쓰는 예시

```matlab
Datapixx('SetPropixxSoftwareTestPatternLoadPage', 0);   % 0번 DRAM 페이지 선택
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `page` | 테스트 패턴을 기록할 DRAM 페이지 번호(`0`~`127`) | 필수 |

## 주의할 점

- `page`는 `0`부터 `127` 사이의 값으로 지정합니다.

---
<sub>출처: [psychtoolbox.org/docs/Datapixx-SetPropixxSoftwareTestPatternLoadPage](https://psychtoolbox.org/docs/Datapixx-SetPropixxSoftwareTestPatternLoadPage) · 확인: 2026-12-24 · 관련: [Datapixx](Datapixx.md), [Datapixx('EnablePropixxSoftwareTestPatternLoad')](Datapixx-EnablePropixxSoftwareTestPatternLoad.md)</sub>
