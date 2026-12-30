# alEnd — 인자 없는 OpenAL 호출 표기 예시

`PsychSound` 개요에서 인자가 없는 OpenAL 명령을 MATLAB에서 호출할 때 빈 괄호를 생략하는 규칙을 설명하기 위해 든 표기 예시입니다.

## 자주 쓰는 예시

```matlab
% C 언어: alEnd();
% MATLAB(MOAL): 인자가 없는 OpenAL 명령은 빈 괄호 ()를 생략합니다
alEnd;
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(표기 예시)* | 실제 호출 함수가 아니라 인자 없는 OpenAL 명령의 MATLAB 표기 규칙 예시 | — |

## 주의할 점

- MATLAB은 C 언어와 달리 인자 없는 함수 호출에 빈 괄호 `()`를 쓰는 구문을 허용하지 않으므로, `alGetError`처럼 인자가 없는 MOAL 함수는 괄호 없이 호출합니다.
- `alEnd`는 `PsychSound` 개요에서 문법 변환 규칙을 설명하기 위해 언급한 예시이며, `Psychtoolbox/PsychSound/MOAL/wrap/`에 포함된 실제 래퍼 함수는 아닙니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychSound](https://psychtoolbox.org/docs/PsychSound) (alEnd 단독 페이지 없음) · 확인: 2026-12-26 · 관련: [PsychSound](PsychSound.md), [MOAL](MOAL.md), [alGetError](alGetError.md)</sub>
