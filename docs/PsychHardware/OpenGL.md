# OpenGL — 3D 그래픽 API와 MOGL 기반 개요

Psychtoolbox의 OpenGL 래퍼(`MOGL`)가 대상으로 삼는 표준 3D 그래픽 API이자, 오디오용 OpenAL(`MOAL`) 설계 모델의 바탕이 된 인터페이스입니다.

## 자주 쓰는 예시

```matlab
InitializeMatlabOpenGL;
help PsychOpenGL
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(API 개요)* | `MOGL`을 통해 MATLAB에서 호출하는 3D 그래픽 API(`PsychSound`의 MOAL이 동일한 API 모델을 따름) | — |

## 주의할 점

- OpenAL의 프로그래밍 모델과 API 구조가 OpenGL과 닮아 OpenGL 경험자가 `PsychSound`/MOAL을 쉽게 익힐 수 있습니다.
- Psychtoolbox에서 OpenGL 함수를 직접 호출하려면 `MOGL` 및 `PsychOpenGL` 문서를 참고합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychSound](https://psychtoolbox.org/docs/PsychSound) · 확인: 2026-12-26 · 관련: [MOGL](MOGL.md), [PsychSound](../PsychSound/PsychSound.md)</sub>
