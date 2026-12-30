# moalcore — MOAL 래퍼가 호출하는 OpenAL 핵심 MEX 파일

MATLAB OpenAL 래퍼 함수(`al*`, `alc*`)가 내부적으로 호출해 C 언어 OpenAL 인터페이스를 실행하는 핵심 MEX 바이너리입니다.

## 자주 쓰는 예시

```matlab
% 일반 사용자는 moalcore를 직접 호출하지 않고 MOAL 래퍼 함수를 사용합니다.
global AL;
InitializeMatlabOpenAL;
vendorName = alGetString(AL.VENDOR); % 내부적으로 moalcore('alGetString', ...) 호출
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `subcommand` | 호출할 OpenAL C 함수 이름 문자열(예: `'alGetString'`, `'alcGetIntegerv'`) | 필수(래퍼 내부 전달) |
| `varargin` | 해당 OpenAL C 함수에 대응하는 타입 변환 인자 목록 | 함수별 상이 |

## 주의할 점

- MOAL은 OpenAL 함수마다 MATLAB 래퍼 M 파일을 제공하므로, 일반 실험 스크립트에서는 `moalcore`를 직접 호출하지 않고 `al*`·`alc*` 래퍼 함수를 사용합니다.
- 이식 가능한 OpenAL MEX 파일을 직접 빌드하거나 확장해야 할 때를 위해 `Psychtoolbox/PsychSound/MOAL/source` 폴더에 C 소스 코드와 `Makefile`이 포함되어 있습니다.
- OpenAL 함수를 호출하기 전에는 `InitializeMatlabOpenAL`을 실행해 `moalcore`와 상수 구조체(`AL`, `ALC`)를 초기화해야 합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychSound](https://psychtoolbox.org/docs/PsychSound) (단독 페이지 미존재·개요 언급 기준) · 확인: 2026-12-26 · 관련: [MOAL](MOAL.md), [InitializeMatlabOpenAL](InitializeMatlabOpenAL.md), [PsychSound](PsychSound.md)</sub>
