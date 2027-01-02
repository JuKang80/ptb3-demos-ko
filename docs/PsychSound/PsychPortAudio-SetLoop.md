# PsychPortAudio('SetLoop') — 버퍼 재생 구간 제한

> 📘 원문 번역본: [PsychPortAudio('SetLoop') — 원문 충실 번역](../../docs-full-ko/PsychSound/PsychPortAudio-SetLoop.md)

오디오 장치 `pahandle`의 현재 재생 버퍼에서 실제로 재생할 시작·끝 구간을 지정합니다. `pahandle`만 넘기면 재생 구간을 버퍼 전체로 초기화합니다.

## 자주 쓰는 예시

```matlab
PsychPortAudio('SetLoop', pahandle, 0.5, 2.0, 1); % 버퍼의 0.5초~2.0초 구간만 재생
PsychPortAudio('SetLoop', pahandle);              % 재생 구간을 버퍼 전체로 초기화
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `pahandle` | 재생 구간을 설정할 오디오 장치 핸들 | 필수 |
| `startSample` | 처음 재생할 위치 (`UnitIsSeconds`에 따라 샘플 또는 초) | `0` (버퍼 처음) |
| `endSample` | 마지막으로 재생할 위치 (`UnitIsSeconds`에 따라 샘플 또는 초) | `max` (버퍼 끝) |
| `UnitIsSeconds` | 구간 단위 (`0`: 샘플 단위, `0`이 아닌 값: 초 단위) | `0` |

## 주의할 점

- 장치가 열려 있고 `FillBuffer`로 사운드 버퍼가 채워져 있어야 적용됩니다. 스트리밍이 아닌 일반 `FillBuffer`를 호출할 때마다 구간 설정은 초기화됩니다.
- 재생 중에도 구간을 바꿀 수 있지만 소리에 끊김이나 잡음이 생길 수 있으므로 정지 상태에서 설정하는 것을 권장합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychPortAudio-SetLoop](https://psychtoolbox.org/docs/PsychPortAudio-SetLoop) · 확인: 2026-12-23 · 관련: [FillBuffer](PsychPortAudio-FillBuffer.md), [Start](PsychPortAudio-Start.md), [Stop](PsychPortAudio-Stop.md), [RescheduleStart](PsychPortAudio-RescheduleStart.md)</sub>
