# PsychPortAudio('RescheduleStart') — 예약된 시작 시각 바꾸기

> 📘 원문 번역본: [PsychPortAudio('RescheduleStart') — 원문 충실 번역](../../docs-full-ko/PsychSound/PsychPortAudio-RescheduleStart.md)

`Start`로 미래 시각에 예약해 둔 오디오 장치 `pahandle`이 실제 재생을 시작하기 전에 새 시작 시각 `when`으로 다시 예약합니다. `waitForStart`를 켜면 첫 샘플이 스피커에 닿은 시각 추정치 `startTime`을 반환합니다.

## 자주 쓰는 예시

```matlab
PsychPortAudio('RescheduleStart', pahandle, targetTime);       % 예약 시작 시각을 targetTime으로 변경
startTime = PsychPortAudio('RescheduleStart', pahandle, 0, 1); % 즉시 시작하고 실제 시작 시각 대기·반환
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `pahandle` | 시작 시각을 다시 예약할 오디오 장치 핸들 | 필수 |
| `when` | 새로 요청할 시작 시스템 시각(초; `0`이면 즉시 시작) | 필수 (`0`은 즉시 시작) |
| `waitForStart` | `0`: 시작만 예약하고 즉시 반환, `1`: 실제 시작할 때까지 대기 후 `startTime` 반환 | `0` |
| `repetitions` | 새로 적용할 재생 반복 횟수 (`Start`와 동일한 의미) | 기존 `Start` 설정 유지 |
| `stopTime` | 새로 적용할 자동 종료 시스템 시각 (`Start`와 동일한 의미) | 기존 `Start` 설정 유지 |

## 주의할 점

- `when`은 항상 재생 시작 시각을 가리키며 시작 정확도는 운영체제·오디오 하드웨어·시스템 부하에 따라 달라집니다.
- 전이중 모드에서 캡처 시작 시각은 재생 시작 시각과 관련되지만 동일하지 않으며, 순수 캡처 모드에서는 `when`이 무시되고 항상 즉시 녹음을 시작합니다.
- `RunMode`를 `1`(핫 스탠바이)로 두면 재생 종료 후에도 `RescheduleStart`로 매우 낮은 지연으로 다음 소리를 다시 시작할 수 있습니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychPortAudio-RescheduleStart](https://psychtoolbox.org/docs/PsychPortAudio-RescheduleStart) · 확인: 2026-12-23 · 관련: [Open](PsychPortAudio-Open.md), [Start](PsychPortAudio-Start.md), [RunMode](PsychPortAudio-RunMode.md), [GetStatus](PsychPortAudio-GetStatus.md)</sub>
