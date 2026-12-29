# HRTF — OpenAL Soft 머리전달함수 기반 공간 사운드 렌더링

OpenAL Soft가 고급 확장 기능으로 지원하는 머리전달함수(HRTF) 기반 입체 음향 렌더링 기능입니다. 직접 호출하는 함수가 아니라 `PsychSound` 공식 개요에서 OpenAL Soft 확장 예시로 언급되는 항목입니다.

## 자주 쓰는 예시

```matlab
% OpenAL 래퍼를 초기화한 뒤 MOAL/OpenAL Soft 환경에서 사운드 기능 사용
InitializeMatlabOpenAL;
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(함수 아님)* | OpenAL Soft의 고급 사운드 렌더링 확장 개념으로 직접 호출하는 MATLAB 함수가 아님 | — |

## 주의할 점

- `PsychSound` 공식 개요에서는 OpenAL Soft가 유연한 HRTF 기반 사운드 렌더링을 지원한다는 점만 소개하므로, 세부 설정은 OpenAL Soft 문서와 `MOAL`·`OpenAL-Soft` 문서를 함께 참고합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychSound](https://psychtoolbox.org/docs/PsychSound) (HRTF 단독 페이지 없음) · 확인: 2026-12-26 · 관련: [PsychSound](PsychSound.md), [OpenAL-Soft](OpenAL-Soft.md), [OpenAL](OpenAL.md), [MOAL](MOAL.md)</sub>
