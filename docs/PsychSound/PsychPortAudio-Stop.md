# PsychPortAudio('Stop') — 오디오 재생·녹음 멈추기

> 📘 원문 번역본: [PsychPortAudio('Stop') — 원문 충실 번역](../../docs-full-ko/PsychSound/PsychPortAudio-Stop.md)

오디오 장치 `pahandle`의 재생 또는 녹음을 중지하거나 자연 종료까지 대기합니다. 실제 시작 시각 추정치, 최종 위치, 버퍼 오류 횟수(`xruns`), 추정 종료 시각을 반환합니다.

## 자주 쓰는 예시

```matlab
PsychPortAudio('Stop', pahandle);                                          % 즉시 중지 요청 후 정지까지 대기
[startTime, endPos, xruns, estStop] = PsychPortAudio('Stop', pahandle, 1); % 자연 종료 대기 후 타이밍·글리치 조회
PsychPortAudio('Stop', pahandle, 3, 0, [], targetStopTime);                % 정지 없이 자동 종료 시각만 재설정
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `pahandle` | 멈출 오디오 장치 핸들 | 필수 |
| `waitForEndOfPlayback` | `0`: 즉시 정중한 중지 요청, `1`: 자연 종료까지 대기, `2`: 아티팩트를 감수한 최단 중단, `3`: 즉시 멈추지 않고 조건 종료 대기 또는 `repetitions`·`stopTime`만 변경 | `0` |
| `blockUntilStopped` | `1`: 실제 정지까지 대기, `0`: 중지 예약만 하고 최소 지연으로 반환 (`waitForEndOfPlayback = 1`이면 항상 대기) | `1` |
| `repetitions` | `Start`·`RescheduleStart`의 반복 횟수를 덮어쓸 새 값 | 기존 설정 유지 |
| `stopTime` | `Start`·`RescheduleStart`의 자동 종료 시스템 시각을 덮어쓸 새 값 | 기존 설정 유지 |

반환값 `[startTime, endPositionSecs, xruns, estStopTime]`은 실제 시작 시각 추정치, 최종 재생·녹음 위치(초), 버퍼 오버런·언더런 횟수, 추정 종료 시각을 뜻합니다.

## 주의할 점

- `waitForEndOfPlayback = 1`은 재생 길이가 정해진 경우에만 동작하며, `stopTime` 없는 무한 반복이나 순수 녹음 세션에서는 무시됩니다.
- `waitForEndOfPlayback = 0`은 하드웨어에 마무리를 요청하므로 호출 뒤에도 몇 밀리초간 소리가 이어질 수 있으며, `2`도 최악의 경우 하드웨어 내부 버퍼 잔여량만큼의 지연(시작 지연 수준)이 생깁니다.
- `blockUntilStopped = 0`이면 반환값이 정의되지 않으며, `xruns = 0`이라도 검출 알고리즘이 일부 글리치를 놓칠 수 있어 글리치 부재를 보장하지는 않습니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychPortAudio-Stop](https://psychtoolbox.org/docs/PsychPortAudio-Stop) · 확인: 2026-12-22 · 관련: [Start](PsychPortAudio-Start.md), [RescheduleStart](PsychPortAudio-RescheduleStart.md), [GetStatus](PsychPortAudio-GetStatus.md), [Close](PsychPortAudio-Close.md)</sub>
