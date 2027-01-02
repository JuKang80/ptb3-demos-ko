# alGetString — OpenAL 열거값 문자열 조회

> 📘 원문 번역본: [alGetString — 원문 충실 번역](../../docs-full-ko/PsychSound/alGetString.md)

지정한 OpenAL 열거값(`enum`)에 해당하는 설명 문자열(`s`)을 조회하는 MOAL 인터페이스 함수입니다. 버전·렌더러·벤더·확장 목록이나 오류 코드 이름을 확인할 때 사용합니다.

## 자주 쓰는 예시

```matlab
global AL;
InitializeMatlabOpenAL;
rendererName = alGetString(AL.RENDERER); % 현재 OpenAL 렌더러 이름 조회
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `enum` | 문자열을 조회할 OpenAL 열거 상수(`AL.VENDOR`, `AL.VERSION`, `AL.RENDERER`, `AL.EXTENSIONS` 또는 오류 코드 상수) | 필수 |

## 주의할 점

- 래퍼 내부에서 `enum`을 `int32(enum)`으로 변환해 `moalcore`에 전달하므로 인자 1개를 반드시 전달해야 합니다.
- 호출 전 `InitializeMatlabOpenAL`로 OpenAL 환경을 초기화하고 `global AL;`을 선언해야 합니다.
- 파일 위치는 `Psychtoolbox/PsychSound/MOAL/wrap/alGetString.m`이며, OpenAL 컨텍스트·장치(ALC) 관련 문자열은 `alcGetString`으로 조회합니다.

---
<sub>출처: [psychtoolbox.org/docs/alGetString](https://psychtoolbox.org/docs/alGetString) · 확인: 2026-12-25 · 관련: [alcGetString](alcGetString.md), [alGetError](alGetError.md), [alGetEnumValue](alGetEnumValue.md), [MOAL](MOAL.md)</sub>
