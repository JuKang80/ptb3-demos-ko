# MOGL — OpenGL용 MATLAB 래퍼 툴박스

Psychtoolbox에서 OpenGL 3D 그래픽 API에 직접 접근할 수 있게 해 주는 MATLAB OpenGL(MOGL) 래퍼 툴박스입니다.

## 자주 쓰는 예시

```matlab
InitializeMatlabOpenGL;
help PsychOpenGL
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(툴박스 개요)* | OpenGL 함수 래핑 모듈이며, 오디오용 MOAL(`PsychSound`)이 MOGL 구조를 기반으로 파생됨 | — |

## 주의할 점

- `PsychSound` 개요에서 MATLAB OpenAL 툴박스(MOAL)의 모태로 소개되는 그래픽 래퍼입니다.
- OpenGL 3D 렌더링을 사용할 때는 `InitializeMatlabOpenGL`과 `PsychOpenGL` 문서를 참고합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychSound](https://psychtoolbox.org/docs/PsychSound) · 확인: 2026-12-26 · 관련: [OpenGL](OpenGL.md), [PsychSound](../PsychSound/PsychSound.md)</sub>
