# RodFundamentalTest — 간상체 분광 감도 생성 테스트

> 📘 원문 번역본: [RodFundamentalTest — 원문 충실 번역](../../docs-full-ko/PsychTests/RodFundamentalTest.md)

`DefaultPhotoreceptors`와 `FillInPhotoreceptors`로 생성한 간상체 기본값(rod fundamental)이 CIE 1924 암소시(scotopic) 감도 함수와 일치하는지 비교하는 테스트 스크립트입니다.

## 자주 쓰는 예시

```matlab
RodFundamentalTest;  % 생성된 간상체 감도와 CIE 1924 암소시 곡선 비교
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(인자 없음)* | 스크립트 형태로 실행되며 별도 입력 인자를 받지 않음 | — |

## 주의할 점

- PTB 색채학(`PsychColorimetric`) 경로와 광수용체 데이터 파일이 MATLAB 검색 경로에 포함돼 있어야 정상 실행됩니다.
- 파일 위치는 `Psychtoolbox/PsychTests/RodFundamentalTest.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/RodFundamentalTest](https://psychtoolbox.org/docs/RodFundamentalTest) · 확인: 2026-12-26 · 관련: [MelanopsinFundamentalTest](MelanopsinFundamentalTest.md), [WavelengthSamplingTest](WavelengthSamplingTest.md)</sub>
