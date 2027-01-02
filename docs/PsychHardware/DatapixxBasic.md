# DatapixxBasic — VPixx 장치 기본 지원 폴더

> 📘 원문 번역본: [DatapixxBasic — 원문 충실 번역](../../docs-full-ko/PsychHardware/DatapixxBasic.md)

VPixx Technologies의 DATAPixx·PROPixx·ResponsePixx 장치를 제어하는 핵심 저수준·고수준 지원 루틴이 모여 있는 폴더입니다.

## 자주 쓰는 예시

```matlab
help DatapixxBasic   % VPixx 기본 지원 함수 목록 확인
DatapixxInfo();      % 연결된 Datapixx 장치 요약 출력
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(없음)* | 개별 함수가 아니라 VPixx 기본 지원 루틴을 묶은 문서 폴더입니다 | — |

## 주의할 점

- 주요 포함 함수: `Datapixx`(저수준 MEX), `PsychDataPixx`(고수준 드라이버), `DatapixxAudioKey`(보이스 키 프로토타입), `DatapixxInfo`(장치 요약 출력), `PsychProPixx`(PROPixx 고속 표시 지원), `ResponsePixx`(버튼 박스 제어).
- 일반 실험에서는 저수준 `Datapixx`보다 `PsychDataPixx`와 `ResponsePixx`를 먼저 검토합니다.

---
<sub>출처: [psychtoolbox.org/docs/DatapixxBasic](https://psychtoolbox.org/docs/DatapixxBasic) · 확인: 2026-12-23 · 관련: [Datapixx](Datapixx.md), [DatapixxAudioKey](DatapixxAudioKey.md), [DatapixxInfo](DatapixxInfo.md), [PsychDataPixx](PsychDataPixx.md), [PsychProPixx](PsychProPixx.md), [ResponsePixx](ResponsePixx.md)</sub>
