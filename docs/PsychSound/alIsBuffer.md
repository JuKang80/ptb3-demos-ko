# alIsBuffer — OpenAL 버퍼 ID 유효성 확인

> 📘 원문 번역본: [alIsBuffer — 원문 충실 번역](../../docs-full-ko/PsychSound/alIsBuffer.md)

지정한 ID(`bid`)가 현재 유효한 OpenAL 오디오 버퍼인지 판별해 불리언 값(`r`)으로 반환하는 MOAL 인터페이스 함수입니다.

## 자주 쓰는 예시

```matlab
global AL;
InitializeMatlabOpenAL;
isValid = alIsBuffer(bufferId); % 유효한 OpenAL 버퍼 ID인지 확인
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `bid` | 유효성을 검사할 OpenAL 버퍼 ID (`alGenBuffers` 반환값) | 필수 |

## 주의할 점

- `alGenBuffers`로 생성해 아직 삭제되지 않은 버퍼 ID이면 참(`AL.TRUE`), `alDeleteBuffers`로 해제되었거나 유효하지 않은 ID이면 거짓(`AL.FALSE`)을 반환합니다.
- 호출 전 `InitializeMatlabOpenAL`로 OpenAL 환경을 초기화하고 `global AL;`을 선언해야 하며, 인자 1개를 반드시 전달해야 합니다.
- 파일 위치는 `Psychtoolbox/PsychSound/MOAL/wrap/alIsBuffer.m`이며, 음원 ID 유효성은 `alIsSource`로 확인합니다.

---
<sub>출처: [psychtoolbox.org/docs/alIsBuffer](https://psychtoolbox.org/docs/alIsBuffer) · 확인: 2026-12-25 · 관련: [alGenBuffers](alGenBuffers.md), [alDeleteBuffers](alDeleteBuffers.md), [alBufferData](alBufferData.md), [alIsSource](alIsSource.md), [MOAL](MOAL.md)</sub>
