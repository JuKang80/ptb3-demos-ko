# alcGetEnumValue — OpenAL 컨텍스트(ALC) 열거형 상수 값 조회

> 📘 원문 번역본: [alcGetEnumValue — 원문 충실 번역](../../docs-full-ko/PsychSound/alcGetEnumValue.md)

현재 활성 OpenAL 디바이스의 ALC 열거형 상수 이름 문자열(`ename`)에 대응하는 정수 상수 값(`ALenum`)을 조회하는 MOAL 인터페이스 함수입니다.

## 자주 쓰는 예시

```matlab
InitializeMatlabOpenAL;
enumValue = alcGetEnumValue('ALC_HRTF_SOFT'); % ALC 확장 열거형 상수 값 조회
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `ename` | 조회할 ALC 열거형 상수의 이름 문자열(`const ALchar*`, 내부에서 `uint8`로 변환) | 필수 |

## 주의할 점

- C 함수와 달리 디바이스 핸들을 직접 넘기지 않으며, `moalcore`가 현재 활성 OpenAL 컨텍스트의 디바이스(`alcGetCurrentContext`)를 자동으로 참조해 조회합니다.
- 존재하지 않는 상수 이름을 전달하면 `0`을 반환하며, 호출 전 `InitializeMatlabOpenAL`로 OpenAL 환경을 초기화해야 합니다.
- 파일 위치는 `Psychtoolbox/PsychSound/MOAL/wrap/alcGetEnumValue.m`이며, 일반 OpenAL(AL) 열거형 상수 조회에는 `alGetEnumValue`를 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/alcGetEnumValue](https://psychtoolbox.org/docs/alcGetEnumValue) · 확인: 2026-12-25 · 관련: [alGetEnumValue](alGetEnumValue.md), [alcGetIntegerv](alcGetIntegerv.md), [alcGetString](alcGetString.md), [MOAL](MOAL.md)</sub>
