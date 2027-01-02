# alEnable — OpenAL 기능 활성화

> 📘 원문 번역본: [alEnable — 원문 충실 번역](../../docs-full-ko/PsychSound/alEnable.md)

지정한 OpenAL 기능(`capability`)을 활성화하는 MOAL 인터페이스 함수입니다.

## 자주 쓰는 예시

```matlab
global AL;
InitializeMatlabOpenAL;
alEnable(capability); % 지정한 OpenAL 기능 활성화
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `capability` | 활성화할 OpenAL 기능 상수(`ALenum`) | 필수 |

## 주의할 점

- `alDisable`로 기능을 끌 수 있으며, 현재 활성 상태는 `alIsEnabled`로 조회합니다.
- 호출 전 `InitializeMatlabOpenAL`로 OpenAL 환경을 초기화하고 `global AL;`을 선언해야 합니다.
- 파일 위치는 `Psychtoolbox/PsychSound/MOAL/wrap/alEnable.m`이며, OpenAL 1.1 코어에는 표준 토글 기능이 적어 주로 확장 기능 활성화에 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/alEnable](https://psychtoolbox.org/docs/alEnable) · 확인: 2026-12-25 · 관련: [alDisable](alDisable.md), [alIsEnabled](alIsEnabled.md), [MOAL](MOAL.md)</sub>
