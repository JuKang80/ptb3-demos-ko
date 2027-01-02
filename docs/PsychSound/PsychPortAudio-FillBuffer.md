# PsychPortAudio('FillBuffer') — 재생 버퍼에 오디오 데이터 채우기

> 📘 원문 번역본: [PsychPortAudio('FillBuffer') — 원문 충실 번역](../../docs-full-ko/PsychSound/PsychPortAudio-FillBuffer.md)

PortAudio 오디오 장치 `pahandle`의 표준 재생 버퍼에 오디오 데이터를 채우거나 재생 중 스트리밍 방식으로 데이터를 이어 채웁니다. 언더플로 여부와 다음 샘플 위치·예측 시작 시각을 반환합니다.

## 자주 쓰는 예시

```matlab
audioData = zeros(2, 48000);                                             % 2채널 스테레오, 48000샘플(-1.0 ~ +1.0)
PsychPortAudio('FillBuffer', pahandle, audioData);                       % 정지 상태에서 버퍼 전체 채우기
[underflow, nextIdx, nextEta] = PsychPortAudio('FillBuffer', pahandle, chunk, 1); % 재생 중 스트리밍 리필
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `pahandle` | 버퍼를 채울 오디오 장치 핸들 | 필수 |
| `bufferdata` | `double`/`single` 행렬(행: 채널, 열: `-1.0`~`+1.0` 샘플, `0.0` 무음) 또는 `CreateBuffer` 핸들 | 필수 |
| `streamingrefill` | `0`: 정지 상태 일괄 채우기(`SetLoop` 구간 초기화), `1`: 재생 중 안전 스트리밍 리필, `2`: 대기 없이 즉시 덮어쓰기 | `0` |
| `startIndex` | `streamingrefill`이 `0`이 아닐 때 채우기 시작할 선형 샘플 인덱스 (`0`이면 무시) | 현재 버퍼 끝에 이어 붙임 (`Append`) |

반환값 `[underflow, nextSampleStartIndex, nextSampleETASecs]`에서 `underflow`가 `1`이면 버퍼 언더플로로 들리는 글리치와 타이밍 어긋남이 발생했음을 뜻합니다. `nextSampleStartIndex`는 다음에 추가할 누적 샘플 인덱스이며, `nextSampleETASecs`는 스트리밍 중 해당 샘플의 예측 시작 시각(재생 중이 아니면 `NaN`)입니다.

## 주의할 점

- 최소 지연을 위해 드라이버가 샘플레이트·형식 변환과 클리핑을 수행하지 않으므로 장치에 맞는 샘플레이트와 `-1.0`~`+1.0` 부동소수점 데이터를 그대로 전달해야 합니다. `CreateBuffer` 핸들을 넘기면 내용이 복사되므로 원본 버퍼를 지워도 안전합니다.
- `streamingrefill = 1`은 이미 재생된 공간이 부족하면 여유가 생길 때까지 대기하며 전체 버퍼 용량보다 큰 데이터를 넣으면 실패합니다.
- `streamingrefill = 2`는 여유 공간을 기다리지 않고 즉시 덮어써 아티팩트나 데이터 손상이 생길 수 있으므로 동작을 정확히 이해한 경우에만 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychPortAudio-FillBuffer](https://psychtoolbox.org/docs/PsychPortAudio-FillBuffer) · 확인: 2026-12-22 · 관련: [CreateBuffer](PsychPortAudio-CreateBuffer.md), [RefillBuffer](PsychPortAudio-RefillBuffer.md), [SetLoop](PsychPortAudio-SetLoop.md), [Start](PsychPortAudio-Start.md)</sub>
