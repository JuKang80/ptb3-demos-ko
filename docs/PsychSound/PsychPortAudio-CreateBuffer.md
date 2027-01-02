# PsychPortAudio('CreateBuffer') — 동적 오디오 재생 버퍼 생성

> 📘 원문 번역본: [PsychPortAudio('CreateBuffer') — 원문 충실 번역](../../docs-full-ko/PsychSound/PsychPortAudio-CreateBuffer.md)

PortAudio 오디오 장치용 동적 재생 버퍼를 만들고 초기 오디오 데이터로 채운 뒤 `bufferhandle`을 반환합니다. 만든 버퍼는 `AddToSchedule`로 재생 스케줄에 붙여 사용하며, 여러 장치나 스케줄에서 동시에 재사용할 수 있습니다.

## 자주 쓰는 예시

```matlab
audioData = zeros(2, 48000); % 2채널 스테레오, 48000샘플(-1.0 ~ +1.0)
bufferHandle = PsychPortAudio('CreateBuffer', pahandle, audioData);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `pahandle` | 버퍼가 속할 오디오 장치 핸들 | 생략 가능 |
| `bufferdata` | `double` 또는 `single` 행렬 (행: 채널, 열: `-1.0`~`+1.0` 샘플, `0.0` 무음) | 필수 |

## 주의할 점

- 최소 지연과 정확한 타이밍을 위해 드라이버가 샘플레이트·형식 변환이나 범위 클리핑을 수행하지 않으므로, 장치에 맞는 샘플레이트와 `-1.0`~`+1.0` 부동소수점(`double`/`single`) 형식으로 데이터를 전달해야 합니다.
- 생성한 버퍼는 `PsychPortAudio('RefillBuffer')`로 언제든 데이터를 교체할 수 있으며, 사용이 끝나면 `PsychPortAudio('DeleteBuffer')`로 해제합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychPortAudio-CreateBuffer](https://psychtoolbox.org/docs/PsychPortAudio-CreateBuffer) · 확인: 2026-12-22 · 관련: [Open](PsychPortAudio-Open.md), [FillBuffer](PsychPortAudio-FillBuffer.md), [RefillBuffer](PsychPortAudio-RefillBuffer.md), [DeleteBuffer](PsychPortAudio-DeleteBuffer.md), [AddToSchedule](PsychPortAudio-AddToSchedule.md), [GetStatus](PsychPortAudio-GetStatus.md)</sub>
