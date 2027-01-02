# alcGetIntegerv — OpenAL 컨텍스트(ALC) 정수 데이터 조회

> 📘 원문 번역본: [alcGetIntegerv — 원문 충실 번역](../../docs-full-ko/PsychSound/alcGetIntegerv.md)

현재 활성 OpenAL 디바이스의 ALC 열거형 상수(`enum`)에 해당하는 정수 데이터 버퍼를 조회하는 MOAL 인터페이스 함수입니다.

## 자주 쓰는 예시

```matlab
global ALC;
InitializeMatlabOpenAL;
alcData = alcGetIntegerv(ALC.MAJOR_VERSION); % ALC 열거형 상수의 정수 데이터 버퍼 조회
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `enum` | 조회할 OpenAL ALC 열거형 상수(예: `ALC.MAJOR_VERSION`, 내부에서 `int32`로 변환) | 필수 |

## 주의할 점

- 래퍼 내부에서 256개 원소의 `uint32` 버퍼(`zeros(1, 256, 'uint32')`)를 할당해 `moalcore`로 값을 채운 뒤 반환합니다.
- 호출 전 `InitializeMatlabOpenAL`로 OpenAL 환경을 초기화하고 `global ALC;`를 선언해야 하며, 인자 1개를 반드시 전달해야 합니다.
- 파일 위치는 `Psychtoolbox/PsychSound/MOAL/wrap/alcGetIntegerv.m`이며, 일반 OpenAL(AL) 정수 상태 조회에는 `alGetIntegerv`를 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/alcGetIntegerv](https://psychtoolbox.org/docs/alcGetIntegerv) · 확인: 2026-12-25 · 관련: [alGetIntegerv](alGetIntegerv.md), [alcGetEnumValue](alcGetEnumValue.md), [alcGetString](alcGetString.md), [MOAL](MOAL.md)</sub>
