# PsychSound — 사운드 폴더 개요 (PsychPortAudio·OpenAL)

> 📘 원문 번역본: [PsychSound — 원문 충실 번역](../../docs-full-ko/PsychSound/PsychSound.md)

`PsychPortAudio`와 `OpenAL`에 기반한 Psychtoolbox 사운드 함수 폴더입니다. 일반적인 오디오 재생·캡처에는 `PsychPortAudio`를, 3차원 공간화 사운드 출력에는 `MOAL`(OpenAL 래퍼)을 사용합니다.

## 자주 쓰는 예시

```matlab
% 3D 공간 사운드(OpenAL) 사용 시 초기화 및 상수 선언
global AL;
InitializeMatlabOpenAL;
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(폴더 개요)* | 직접 호출하는 함수가 아니며 저수준 OpenAL 래퍼(`MOAL/wrap/`), 고수준 사운드 함수(`PsychSound/`), 데모(`PsychDemos/SoundDemos`)로 구성 | — |

## 주의할 점

- 일반적인 오디오 캡처·출력은 `PsychPortAudio`와 `InitializePsychSound`를 우선 사용하며, 3차원 공간화·도플러·에코·리버브 같은 공간 음향 효과가 필요할 때 `MOAL`을 사용합니다.
- MATLAB에서 OpenAL 함수를 호출할 때는 반환값을 왼쪽 출력 인자로 받고, 인자 없는 명령은 빈 괄호를 생략(`alEnd;`)하며, 상수는 `AL_` 대신 `AL.` 접두사(`AL.TRUE`)를 쓰고 서브루틴마다 `global AL;`(ALC 상수 사용 시 `global ALC;`)을 선언합니다.
- `MOAL/wrap/`에서 `_` 접두사가 붙은 함수는 아직 구현되지 않았으며, 동시 재생 소스·채널 수, 처리 지연, 3D 렌더링 품질은 운영체제와 사운드 하드웨어 등급에 따라 달라집니다. C로 작성한 제3자 OpenAL MEX 파일도 `InitializeMatlabOpenAL` 호출만으로 활성 OpenAL 컨텍스트를 공유할 수 있습니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychSound](https://psychtoolbox.org/docs/PsychSound) · 확인: 2026-12-23 · 관련: [PsychPortAudio](PsychPortAudio.md), [MOAL](MOAL.md), [OpenAL](OpenAL.md), [InitializeMatlabOpenAL](InitializeMatlabOpenAL.md), [SoundDemos](../PsychDemos/SoundDemos.md)</sub>
