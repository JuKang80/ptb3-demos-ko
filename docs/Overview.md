# Overview — Psychtoolbox란 무엇인가

MATLAB과 Octave에서 하드웨어 수준의 정밀 타이밍으로 시각·청각 자극을 생성·제시하고 참가자 반응을 수집할 수 있도록 지원하는 정신물리학·신경과학 실험 도구 상자입니다.

## 자주 쓰는 예시

```matlab
PsychDefaultSetup(2);
screenNumber = max(Screen('Screens'));
[window, windowRect] = PsychImaging('OpenWindow', screenNumber, 0.5);
vbl = Screen('Flip', window);
sca;
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(개요 문서)* | Psychtoolbox의 설계 목적과 핵심 기능을 소개하는 안내 페이지 | — |

## 주의할 점

- C 같은 저수준 언어의 하드웨어 제어 능력(프레임버퍼·CLUT 접근, VBL 동기화, 1 ms 미만 타이밍, OpenGL 직접 호출)과 MATLAB/Octave의 빠른 프로토타이핑 장점을 결합합니다.
- 영상 재생·캡처, 저지연 오디오, 하드웨어 트리거, 일반·특수 입력 장치 제어, 색 공간 변환 및 QUEST 역치 추정 루틴을 함께 제공합니다.
- 처음 시작할 때는 MATLAB 문법, 자극·반응 제어, 실험 흐름 구성을 동시에 익혀야 하므로 `PsychDemos`의 예제 스크립트를 참고하는 것이 효율적입니다.

---
<sub>출처: [psychtoolbox.org/overview.html](https://psychtoolbox.org/overview.html) · 확인: 2026-12-22 · 관련: [PsychImaging](PsychImaging.md), [SyncTrouble](SyncTrouble.md), [OpenWindow](Screen/OpenWindow.md), [Flip](Screen/Flip.md)</sub>
