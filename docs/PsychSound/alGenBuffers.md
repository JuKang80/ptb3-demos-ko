# alGenBuffers — OpenAL 오디오 버퍼 생성

> 📘 원문 번역본: [alGenBuffers — 원문 충실 번역](../../docs-full-ko/PsychSound/alGenBuffers.md)

지정한 개수(`n`)만큼 OpenAL 오디오 버퍼를 생성하고 버퍼 ID 배열을 반환하는 MOAL 인터페이스 함수입니다.

## 자주 쓰는 예시

```matlab
global AL;
InitializeMatlabOpenAL;
bufferId = alGenBuffers(1); % 오디오 버퍼 1개 생성
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `n` | 생성할 오디오 버퍼 개수(`ALsizei`) | 필수 |

## 주의할 점

- 생성된 버퍼 ID는 `uint32` 행 벡터(`1 × n`)로 반환되며, 이후 `alBufferData`로 오디오 파형 데이터를 채워 넣습니다.
- 사용이 끝난 버퍼는 소스 연결을 해제한 뒤 `alDeleteBuffers`로 삭제해 메모리를 해제합니다.
- 파일 위치는 `Psychtoolbox/PsychSound/MOAL/wrap/alGenBuffers.m`이며, 호출 전 `InitializeMatlabOpenAL`로 OpenAL 환경을 초기화해야 합니다.

---
<sub>출처: [psychtoolbox.org/docs/alGenBuffers](https://psychtoolbox.org/docs/alGenBuffers) · 확인: 2026-12-25 · 관련: [alDeleteBuffers](alDeleteBuffers.md), [alBufferData](alBufferData.md), [alIsBuffer](alIsBuffer.md), [alGenSources](alGenSources.md), [MOAL](MOAL.md)</sub>
