# OpenAL-Soft — GNU/Linux용 오픈소스 OpenAL 오디오 구현

OpenAL의 자유·오픈소스(FOSS) 구현체로, 주로 GNU/Linux 환경에서 사용하며 HRTF 등 다양한 고급 확장 기능을 제공합니다. 직접 호출하는 함수가 아니라 `PsychSound` 공식 개요에서 소개하는 기반 라이브러리([openal-soft.org](https://openal-soft.org))입니다.

## 자주 쓰는 예시

```matlab
% MOAL을 초기화해 시스템의 OpenAL(또는 OpenAL Soft) 환경 사용
InitializeMatlabOpenAL;
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(함수 아님)* | OpenAL의 오픈소스 구현체 명칭으로 직접 호출하는 MATLAB 함수가 아님 | — |

## 주의할 점

- Psychtoolbox에서 OpenAL Soft의 고급 기능을 쓰려면 `InitializeMatlabOpenAL`로 MOAL 래퍼를 초기화한 뒤 OpenAL 함수를 호출합니다.
- `PsychSound` 개요 문서에는 OpenAL Soft의 세부 설정 절차가 별도로 기재되어 있지 않으므로, 구체적인 구성은 공식 사이트([openal-soft.org](https://openal-soft.org))와 `MOAL` 문서를 함께 참고합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychSound](https://psychtoolbox.org/docs/PsychSound) (OpenAL-Soft 단독 페이지 없음) · 확인: 2026-12-26 · 관련: [PsychSound](PsychSound.md), [OpenAL](OpenAL.md), [HRTF](HRTF.md), [MOAL](MOAL.md)</sub>
