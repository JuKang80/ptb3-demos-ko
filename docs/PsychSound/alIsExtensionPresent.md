# alIsExtensionPresent — OpenAL 확장 기능 지원 여부 확인

> 📘 원문 번역본: [alIsExtensionPresent — 원문 충실 번역](../../docs-full-ko/PsychSound/alIsExtensionPresent.md)

지정한 이름(`extname`)의 OpenAL 확장 기능이 현재 OpenAL 구현에서 지원되는지 불리언 값(`r`)으로 확인하는 MOAL 인터페이스 함수입니다.

## 자주 쓰는 예시

```matlab
global AL;
InitializeMatlabOpenAL;
hasFloat32 = alIsExtensionPresent('AL_EXT_FLOAT32'); % 32비트 부동소수점 오디오 확장 지원 확인
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `extname` | 지원 여부를 확인할 OpenAL 확장 이름 문자열(예: `'AL_EXT_FLOAT32'`) | 필수 |

## 주의할 점

- 래퍼 내부에서 `extname`을 `uint8(extname)`으로 변환해 `moalcore`에 전달하므로 문자형 배열(char vector)을 인자 1개로 전달해야 합니다.
- 호출 전 `InitializeMatlabOpenAL`로 OpenAL 환경을 초기화하고 `global AL;`을 선언해야 합니다.
- 파일 위치는 `Psychtoolbox/PsychSound/MOAL/wrap/alIsExtensionPresent.m`이며, 전체 지원 확장 목록은 `alGetString(AL.EXTENSIONS)`로 확인할 수 있습니다.

---
<sub>출처: [psychtoolbox.org/docs/alIsExtensionPresent](https://psychtoolbox.org/docs/alIsExtensionPresent) · 확인: 2026-12-25 · 관련: [alGetString](alGetString.md), [alGetEnumValue](alGetEnumValue.md), [MOAL](MOAL.md)</sub>
