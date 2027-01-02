# alGenSources — OpenAL 오디오 소스 생성

> 📘 원문 번역본: [alGenSources — 원문 충실 번역](../../docs-full-ko/PsychSound/alGenSources.md)

지정한 개수(`n`)만큼 OpenAL 오디오 소스를 생성하고 소스 ID 배열을 반환하는 MOAL 인터페이스 함수입니다.

## 자주 쓰는 예시

```matlab
global AL;
InitializeMatlabOpenAL;
sourceId = alGenSources(1); % 오디오 소스 1개 생성
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `n` | 생성할 오디오 소스 개수(`ALsizei`) | 필수 |

## 주의할 점

- 생성된 소스 ID는 `uint32` 열 벡터(`n × 1`)로 반환되며, `alSourcei(sourceId, AL.BUFFER, bufferId)`로 버퍼를 연결한 뒤 `alSourcePlay`로 재생합니다.
- 사용이 끝난 소스는 `alDeleteSources`로 삭제하며, 동시에 생성할 수 있는 최대 소스 수는 하드웨어와 OpenAL 드라이버에 따라 제한됩니다.
- 파일 위치는 `Psychtoolbox/PsychSound/MOAL/wrap/alGenSources.m`이며, 호출 전 `InitializeMatlabOpenAL`로 OpenAL 환경을 초기화해야 합니다.

---
<sub>출처: [psychtoolbox.org/docs/alGenSources](https://psychtoolbox.org/docs/alGenSources) · 확인: 2026-12-25 · 관련: [alDeleteSources](alDeleteSources.md), [alIsSource](alIsSource.md), [alSourcePlay](alSourcePlay.md), [alGenBuffers](alGenBuffers.md), [MOAL](MOAL.md)</sub>
