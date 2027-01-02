# PsychPortAudio('Start') — 오디오 재생·녹음 시작

> 📘 원문 번역본: [PsychPortAudio('Start') — 원문 충실 번역](../../docs-full-ko/PsychSound/PsychPortAudio-Start.md)

오디오 장치 `pahandle`의 재생(출력 장치), 녹음(캡처 장치), 또는 둘 다(전이중 장치)를 시작합니다. `waitForStart`를 켜면 첫 오디오 샘플이 스피커에 닿은 시각 추정치 `startTime`을 반환합니다.

## 자주 쓰는 예시

```matlab
PsychPortAudio('Start', pahandle, 1, 0, 0);                      % 1회 즉시 재생 예약(비동기)
startTime = PsychPortAudio('Start', pahandle, 1, targetTime, 1); % 지정 시각 재생 후 실제 시작 시각 반환
PsychPortAudio('Start', pahandle, 0, 0, 0, GetSecs + 5);         % 5초 뒤 자동 종료되도록 무한 반복 시작
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `pahandle` | 시작할 오디오 장치 핸들 | 필수 |
| `repetitions` | 재생 반복 횟수 (`0`: `Stop`까지 무한 반복, `1.5` 등 소수 허용) | `1` |
| `when` | 요청 시작 시스템 시각(초; `0`이면 즉시 시작) | `0` |
| `waitForStart` | `0`: 시작만 예약하고 즉시 반환, `1`: 실제 시작까지 대기 후 `startTime` 반환 | `0` |
| `stopTime` | 반복이 남았더라도 자동 정지할 최대 시스템 시각(초) | `inf` |
| `resume` | `0`: 버퍼 처음부터 재생, `1`: 마지막으로 멈춘 위치에서 이어 재생 | `0` |

## 주의할 점

- `when`은 항상 재생 시작 시각을 가리키며 시작 정확도는 운영체제·오디오 하드웨어·시스템 부하에 따라 달라집니다.
- 전이중 모드에서 캡처 시작 시각은 재생 시작 시각과 관련되지만 동일하지 않으며, 순수 캡처 모드에서는 `when`이 무시되고 항상 즉시 녹음을 시작합니다.
- 여러 타임스탬프의 구체적인 의미는 `GetStatus` 문서를 참고합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychPortAudio-Start](https://psychtoolbox.org/docs/PsychPortAudio-Start) · 확인: 2026-12-22 · 관련: [Stop](PsychPortAudio-Stop.md), [RescheduleStart](PsychPortAudio-RescheduleStart.md), [GetStatus](PsychPortAudio-GetStatus.md), [FillBuffer](PsychPortAudio-FillBuffer.md)</sub>
