# OpenAL — PsychSound 기반 크로스플랫폼 3D 오디오 라이브러리

`PsychPortAudio`와 함께 `PsychSound`를 구성하는 무료 크로스플랫폼 오디오 라이브러리입니다. 3D 공간화 사운드, 다채널 출력, 스트리밍, 오디오 캡처, 에코·리버브·감쇠·도플러 같은 음향 특수 효과를 지원합니다.

## 자주 쓰는 예시

```matlab
% MATLAB에서 OpenAL 함수를 호출하기 전 MOAL 초기화
InitializeMatlabOpenAL;
moaldemo;
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(함수 아님)* | 오디오 라이브러리 명칭이며 MATLAB에서는 `MOAL` 래퍼를 통해 개별 `al*`·`alc*` 함수를 호출 | — |

## 주의할 점

- MATLAB에서 OpenAL 명령을 직접 호출하려면 `MOAL` 툴박스를 사용해야 하며, 호출 전 `InitializeMatlabOpenAL`을 먼저 실행해야 합니다.
- 개별 OpenAL 함수 사용법은 `docs/PsychSound/`의 `al*`·`alc*` 문서와 `MOAL` 문서를 참고합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychSound](https://psychtoolbox.org/docs/PsychSound) (OpenAL 단독 404) · 확인: 2026-12-26 · 관련: [PsychSound](PsychSound.md), [MOAL](MOAL.md), [InitializeMatlabOpenAL](InitializeMatlabOpenAL.md), [OpenAL-Soft](OpenAL-Soft.md)</sub>
