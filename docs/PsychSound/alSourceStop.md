# alSourceStop — OpenAL 음원 재생 정지

> 📘 원문 번역본: [alSourceStop — 원문 충실 번역](../../docs-full-ko/PsychSound/alSourceStop.md)

OpenAL 음원(`sid`)의 재생을 멈추고 정지(`AL.STOPPED`) 상태로 전환하는 MOAL 인터페이스 함수입니다.

## 자주 쓰는 예시

```matlab
global AL;
InitializeMatlabOpenAL;
alSourceStop(sourceId); % 지정한 OpenAL 음원 재생 정지
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `sid` | 정지할 OpenAL 음원 ID (`alGenSources` 반환값) | 필수 |

## 주의할 점

- 정지된 음원은 큐에 쌓인 모든 버퍼가 처리 완료(`AL.BUFFERS_PROCESSED`) 상태가 되며, 다시 `alSourcePlay`를 호출하면 처음부터 재생합니다.
- 현재 재생 위치를 유지한 채 잠시 멈추려면 `alSourceStop` 대신 `alSourcePause`를 사용합니다.
- 파일 위치는 `Psychtoolbox/PsychSound/MOAL/wrap/alSourceStop.m`이며, 여러 음원을 동시에 정지할 때는 `alSourceStopv`를 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/alSourceStop](https://psychtoolbox.org/docs/alSourceStop) · 확인: 2026-12-25 · 관련: [alSourceStopv](alSourceStopv.md), [alSourcePlay](alSourcePlay.md), [alSourcePause](alSourcePause.md), [alSourceRewind](alSourceRewind.md), [MOAL](MOAL.md)</sub>
