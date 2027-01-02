# alcGetString — OpenAL 컨텍스트(ALC) 문자열 정보 조회

> 📘 원문 번역본: [alcGetString — 원문 충실 번역](../../docs-full-ko/PsychSound/alcGetString.md)

현재 활성 OpenAL 디바이스의 ALC 열거형 상수(`enum`)에 해당하는 문자열 정보를 조회하는 MOAL 인터페이스 함수입니다.

## 자주 쓰는 예시

```matlab
global ALC;
InitializeMatlabOpenAL;
deviceName = alcGetString(ALC.DEVICE_SPECIFIER); % 현재 OpenAL 출력 디바이스 이름 조회
extensionList = alcGetString(ALC.EXTENSIONS);    % 지원 ALC 확장 목록 문자열 조회
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `enum` | 조회할 OpenAL ALC 열거형 상수(예: `ALC.DEVICE_SPECIFIER`, `ALC.EXTENSIONS`, 내부에서 `int32`로 변환) | 필수 |

## 주의할 점

- 래퍼 내부에서 `enum`을 `int32(enum)`으로 변환해 `moalcore('alcGetString', ...)`에 전달하며, 인자 1개를 반드시 넘겨야 합니다.
- 호출 전 `InitializeMatlabOpenAL`로 OpenAL 환경을 초기화하고 `global ALC;`를 선언해야 합니다.
- 파일 위치는 `Psychtoolbox/PsychSound/MOAL/wrap/alcGetString.m`이며, 일반 OpenAL(AL) 문자열 조회에는 `alGetString`을 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/alcGetString](https://psychtoolbox.org/docs/alcGetString) · 확인: 2026-12-25 · 관련: [alGetString](alGetString.md), [alcGetEnumValue](alcGetEnumValue.md), [alcGetIntegerv](alcGetIntegerv.md), [MOAL](MOAL.md)</sub>
