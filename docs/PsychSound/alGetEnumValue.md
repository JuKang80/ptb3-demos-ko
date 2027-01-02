# alGetEnumValue — OpenAL 열거형 이름으로 상수 값 조회

> 📘 원문 번역본: [alGetEnumValue — 원문 충실 번역](../../docs-full-ko/PsychSound/alGetEnumValue.md)

OpenAL 열거형 상수의 이름 문자열(`ename`)에 대응하는 정수 상수 값(`ALenum`)을 조회하는 MOAL 인터페이스 함수입니다.

## 자주 쓰는 예시

```matlab
global AL;
InitializeMatlabOpenAL;
enumVal = alGetEnumValue('AL_FORMAT_MONO16');
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `ename` | 조회할 OpenAL 열거형 상수의 이름 문자열(`const ALchar*`) | 필수 |

## 주의할 점

- 주로 `AL.` 전역 구조체에 미리 정의되지 않은 확장 기능(extension) 상수 값을 런타임에 조회할 때 사용하며, 존재하지 않는 이름이면 `0`(`AL.NONE`)을 반환합니다.
- 래퍼 내부에서 `ename`을 `uint8(ename)`으로 변환해 `moalcore`에 전달하며, 호출 전 `InitializeMatlabOpenAL`로 OpenAL 환경을 초기화해야 합니다.
- 파일 위치는 `Psychtoolbox/PsychSound/MOAL/wrap/alGetEnumValue.m`이며, 컨텍스트(ALC) 열거형 조회는 `alcGetEnumValue`를 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/alGetEnumValue](https://psychtoolbox.org/docs/alGetEnumValue) · 확인: 2026-12-25 · 관련: [alcGetEnumValue](alcGetEnumValue.md), [alIsExtensionPresent](alIsExtensionPresent.md), [alGetString](alGetString.md), [MOAL](MOAL.md)</sub>
