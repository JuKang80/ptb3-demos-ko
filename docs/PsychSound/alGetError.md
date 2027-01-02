# alGetError — OpenAL 현재 오류 코드 조회 및 초기화

> 📘 원문 번역본: [alGetError — 원문 충실 번역](../../docs-full-ko/PsychSound/alGetError.md)

OpenAL 호출 과정에서 발생한 현재 오류 상태 코드(`ALenum`)를 반환하고 오류 플래그를 `AL.NO_ERROR`로 초기화하는 MOAL 인터페이스 함수입니다.

## 자주 쓰는 예시

```matlab
global AL;
InitializeMatlabOpenAL;
errCode = alGetError; % 현재 오류 코드 조회 및 초기화
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(인자 없음)* | 입력 인자 없이 호출하며 현재 OpenAL 오류 코드(`ALenum`, 정상 시 `AL.NO_ERROR`)를 반환 | — |

## 주의할 점

- 인자를 받지 않으므로 MATLAB에서 빈 괄호 없이 `errCode = alGetError;` 형태로 호출해야 하며, 인자를 넘기면 오류가 발생합니다.
- 호출하는 즉시 OpenAL 내부 오류 상태가 `AL.NO_ERROR`로 지워지므로, 특정 호출의 오류만 확인하려면 실행 직전에 `alGetError;`로 이전 오류를 먼저 비워 둡니다.
- 파일 위치는 `Psychtoolbox/PsychSound/MOAL/wrap/alGetError.m`이며, 오류 코드 설명 문자열은 `alGetString(errCode)`로 확인할 수 있습니다.

---
<sub>출처: [psychtoolbox.org/docs/alGetError](https://psychtoolbox.org/docs/alGetError) · 확인: 2026-12-25 · 관련: [alGetString](alGetString.md), [alEnd](alEnd.md), [InitializeMatlabOpenAL](InitializeMatlabOpenAL.md), [MOAL](MOAL.md)</sub>
