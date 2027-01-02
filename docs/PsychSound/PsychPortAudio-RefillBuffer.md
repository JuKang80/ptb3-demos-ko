# PsychPortAudio('RefillBuffer') — 재생 버퍼 일부 다시 채우기

> 📘 원문 번역본: [PsychPortAudio('RefillBuffer') — 원문 충실 번역](../../docs-full-ko/PsychSound/PsychPortAudio-RefillBuffer.md)

PortAudio 오디오 장치 `pahandle`의 기존 재생 버퍼 일부를 새 오디오 데이터 `bufferdata`로 덮어씁니다.

## 자주 쓰는 예시

```matlab
PsychPortAudio('RefillBuffer', pahandle, 0, newChunk, 0);     % 표준 버퍼 처음부터 덮어쓰기
PsychPortAudio('RefillBuffer', pahandle, 0, newChunk, 24000); % 24000번 샘플 프레임부터 덮어쓰기
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `pahandle` | 버퍼를 수정할 오디오 장치 핸들 | 필수 |
| `bufferhandle` | 다시 채울 버퍼 핸들 (`FillBuffer` 표준 버퍼는 `0`) | `0` |
| `bufferdata` | `double`/`single` 행렬(행: 채널, 열: `-1.0`~`+1.0` 샘플, `0.0` 무음) 또는 `CreateBuffer` 핸들 | 필수 |
| `startIndex` | 덮어쓰기를 시작할 버퍼 내 샘플 프레임 오프셋 (`0`이 버퍼 처음) | `0` |

## 주의할 점

- 기존 버퍼 크기를 바꿀 수 없으므로 현재 버퍼 용량보다 큰 데이터는 넣을 수 없습니다. 버퍼 크기를 늘리려면 `FillBuffer`를 호출하거나 새 버퍼를 만들어야 합니다.
- 최소 지연을 위해 드라이버가 샘플레이트·형식 변환과 클리핑을 수행하지 않으므로 장치 규격에 맞는 부동소수점 데이터를 넘겨야 합니다. `CreateBuffer` 핸들을 넘기면 내용이 복사되므로 원본 버퍼를 지워도 안전합니다.
- 재생 중에도 실시간 호출할 수 있지만 현재 재생 중인 구간을 덮어쓰면 오디오 아티팩트가 들릴 수 있으므로, 끊김 없는 스트리밍에는 `FillBuffer`의 `streamingrefill` 옵션을 권장합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychPortAudio-RefillBuffer](https://psychtoolbox.org/docs/PsychPortAudio-RefillBuffer) · 확인: 2026-12-23 · 관련: [Open](PsychPortAudio-Open.md), [FillBuffer](PsychPortAudio-FillBuffer.md), [CreateBuffer](PsychPortAudio-CreateBuffer.md), [GetStatus](PsychPortAudio-GetStatus.md)</sub>
