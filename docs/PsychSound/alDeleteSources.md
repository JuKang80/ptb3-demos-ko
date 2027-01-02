# alDeleteSources — OpenAL 오디오 소스 삭제

> 📘 원문 번역본: [alDeleteSources — 원문 충실 번역](../../docs-full-ko/PsychSound/alDeleteSources.md)

`alGenSources`로 생성한 OpenAL 오디오 소스 `n`개를 삭제하고 관련 자원을 해제하는 MOAL 인터페이스 함수입니다.

## 자주 쓰는 예시

```matlab
alSourceStop(sourceId);
alDeleteSources(1, sourceId);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `n` | 삭제할 소스 개수(`ALsizei`) | 필수 |
| `sources` | 삭제할 OpenAL 소스 ID 스칼라 또는 벡터(`const ALuint*`) | 필수 |

## 주의할 점

- 소스를 삭제하기 전에 `alSourceStop`으로 재생을 멈추고, 더 이상 쓰지 않는 버퍼는 `alDeleteBuffers`로 별도 해제합니다.
- 래퍼 내부에서 `sources`를 `uint32(sources)`로 변환해 `moalcore`에 전달하며, 2개 인자를 모두 넘겨야 합니다.
- 파일 위치는 `Psychtoolbox/PsychSound/MOAL/wrap/alDeleteSources.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/alDeleteSources](https://psychtoolbox.org/docs/alDeleteSources) · 확인: 2026-12-25 · 관련: [alGenSources](alGenSources.md), [alSourceStop](alSourceStop.md), [alIsSource](alIsSource.md), [alDeleteBuffers](alDeleteBuffers.md), [MOAL](MOAL.md)</sub>
