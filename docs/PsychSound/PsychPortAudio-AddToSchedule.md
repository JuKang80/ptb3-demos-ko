# PsychPortAudio('AddToSchedule') — 오디오 재생 스케줄에 항목 추가

> 📘 원문 번역본: [PsychPortAudio('AddToSchedule') — 원문 충실 번역](../../docs-full-ko/PsychSound/PsychPortAudio-AddToSchedule.md)

`UseSchedule`로 생성해 활성화한 오디오 장치 `pahandle`의 재생 스케줄에 새 버퍼 슬롯이나 타이밍 제어 명령 슬롯을 추가합니다. 추가 성공 여부 `success`와 남은 빈 슬롯 수 `freeslots`를 반환합니다.

## 자주 쓰는 예시

```matlab
[success, freeSlots] = PsychPortAudio('AddToSchedule', pahandle, bufferHandle, 1);
[success, freeSlots] = PsychPortAudio('AddToSchedule', pahandle, bufferHandle, 1, 0, 0.5, 1); % 0~0.5초 구간 재생
[success, freeSlots] = PsychPortAudio('AddToSchedule', pahandle, -5, targetTime);             % 절대 시각 targetTime에 재개(명령 1+4)
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `pahandle` | 스케줄을 수정할 오디오 장치 핸들 | 필수 |
| `bufferHandle` | 재생할 오디오 버퍼 핸들 (음수이면 명령 슬롯으로 동작) | `0` (`FillBuffer` 표준 버퍼) |
| `repetitions` | 슬롯 반복 횟수(양의 소수 허용, `0` 무한 반복 불가) 또는 명령 슬롯의 초 단위 `tWhen` | `1` |
| `startSample` | 재생 루프 시작 위치 (`UnitIsSeconds`에 따라 샘플 프레임 또는 초) | `0` |
| `endSample` | 재생 루프 종료 위치 (`UnitIsSeconds`에 따라 샘플 프레임 또는 초) | `max` (버퍼 끝) |
| `UnitIsSeconds` | 구간 단위 (`0`: 샘플 프레임, `1`: 초 단위 실시간) | `0` |
| `specialFlags` | 특수 처리 플래그 (`1`을 설정·합산하면 소비 후에도 슬롯을 유지해 스케줄 자동 반복 시 재사용) | `0` |

음수 `bufferHandle`은 명령 코드를 합산해 지정합니다(`1`: 일시정지 후 `tWhen`에 재개, `2`: `tWhen`으로 종료 재예약; 시간 기준 `+4`: `GetSecs()` 절대 시각, `+8`: 마지막 요청 시작 시각 기준 차, `+16`: 마지막 실제 시작 시각 기준 차). 예를 들어 절대 시각 재개는 `-(1+4) = -5`를 넘깁니다.

## 주의할 점

- 스케줄이 가득 차 `success`가 `0`이면 재생 중에는 빈 슬롯이 생길 때까지 잠시 뒤 재시도하고, 정지 상태에서는 `UseSchedule`로 더 큰 스케줄을 다시 할당해야 합니다.
- 스케줄 재생이 자연 종료되거나 `Stop`으로 멈춘 뒤에는 `UseSchedule`의 `enableFlag`를 `2`나 `3`으로 호출해 비우거나 재활성화해야 다음 `Start` 동작이 정상 보장됩니다(자동 반복하려면 모든 슬롯에 `specialFlags = 1` 설정).
- 명령 슬롯의 시간 기준 중 `+32`(마지막 요청 종료 시각 기준)와 `+64`(마지막 실제 종료 시각 기준)는 결함이 있어 사용할 수 없으며, `repetitions = 0`(무한 반복)도 지원하지 않습니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychPortAudio-AddToSchedule](https://psychtoolbox.org/docs/PsychPortAudio-AddToSchedule) · 확인: 2026-12-23 · 관련: [FillBuffer](PsychPortAudio-FillBuffer.md), [Start](PsychPortAudio-Start.md), [Stop](PsychPortAudio-Stop.md), [RescheduleStart](PsychPortAudio-RescheduleStart.md), [UseSchedule](PsychPortAudio-UseSchedule.md)</sub>
