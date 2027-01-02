# alIsEnabled — OpenAL 기능 활성화 여부 확인

> 📘 원문 번역본: [alIsEnabled — 원문 충실 번역](../../docs-full-ko/PsychSound/alIsEnabled.md)

지정한 OpenAL 기능(`capability`)이 현재 활성화되어 있는지 불리언 값(`r`)으로 확인하는 MOAL 인터페이스 함수입니다.

## 자주 쓰는 예시

```matlab
global AL;
InitializeMatlabOpenAL;
isEnabled = alIsEnabled(capability); % 지정한 OpenAL 기능의 활성 상태 확인
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `capability` | 활성 여부를 확인할 OpenAL 기능 상수(`ALenum`) | 필수 |

## 주의할 점

- 기능 활성·비활성 전환은 `alEnable`과 `alDisable`로 수행하며, 내부적으로 `moalcore`를 호출하므로 인자 1개를 반드시 전달해야 합니다.
- 호출 전 `InitializeMatlabOpenAL`로 OpenAL 환경을 초기화하고 `global AL;`을 선언해야 합니다.
- 파일 위치는 `Psychtoolbox/PsychSound/MOAL/wrap/alIsEnabled.m`이며, OpenAL 1.1 코어에는 표준 토글 기능이 적어 주로 확장 기능 상태 확인에 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/alIsEnabled](https://psychtoolbox.org/docs/alIsEnabled) · 확인: 2026-12-25 · 관련: [alEnable](alEnable.md), [alDisable](alDisable.md), [alGetBoolean](alGetBoolean.md), [MOAL](MOAL.md)</sub>
