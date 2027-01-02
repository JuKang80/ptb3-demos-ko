# Datapixx('SetTouchpixxLog') — TOUCHPixx 터치 패널 로깅 설정

> 📘 원문 번역본: [Datapixx('SetTouchpixxLog') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Datapixx-SetTouchpixxLog.md)

TOUCHPixx 터치 패널의 눌림·이동·해제 좌표와 타임태그를 기록할 내부 RAM 로그 버퍼를 초기화합니다.

## 자주 쓰는 예시

```matlab
Datapixx('SetTouchpixxLog', 12e6, 1000);   % 버퍼 시작 주소·크기 설정
Datapixx('StartTouchpixxLog');             % 터치 로깅 시작
Datapixx('RegWrRd');
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `bufferBaseAddress` | 기록 데이터를 저장할 Datapixx 내부 RAM 시작 주소(바이트) | `12e6` |
| `numBufferFrames` | 원형 로그 버퍼 크기(프레임 수, 연속 `ReadTouchpixxLog` 사이 모든 전이를 담을 크기 필요) | `1000` |

## 주의할 점

- 컨트롤러는 5kHz 이상으로 패널을 폴링하며 눌림 시 x·y 좌표와 타임태그를, 연속 로깅 시 200Hz로 후속 좌표를, 해제 시 `(0, 0)`과 타임태그를 기록합니다.
- 첫 `StartTouchpixxLog` 전에 반드시 `SetTouchpixxLog`로 로그를 초기화해야 하며, 이후에는 `StartTouchpixxLog`와 `StopTouchpixxLog`를 반복 호출할 수 있습니다.
- TOUCHPixx는 디지털 입력 자원을 공유하므로 디지털 입력 로깅(`StartDinLog`)과 동시에 사용할 수 없습니다. 예제는 `Touchpixx*Demo`를 참고합니다.

---
<sub>출처: [psychtoolbox.org/docs/Datapixx-SetTouchpixxLog](https://psychtoolbox.org/docs/Datapixx-SetTouchpixxLog) · 확인: 2026-12-23 · 관련: [Datapixx](Datapixx.md), [Datapixx('EnableTouchpixx')](Datapixx-EnableTouchpixx.md), [Datapixx('GetTouchpixxCoordinates')](Datapixx-GetTouchpixxCoordinates.md), [Datapixx('StartTouchpixxLog')](Datapixx-StartTouchpixxLog.md), [Datapixx('StopTouchpixxLog')](Datapixx-StopTouchpixxLog.md), [Datapixx('ReadTouchpixxLog')](Datapixx-ReadTouchpixxLog.md), [Datapixx('EnableTouchpixxLogContinuousMode')](Datapixx-EnableTouchpixxLogContinuousMode.md), [Datapixx('GetTouchpixxStatus')](Datapixx-GetTouchpixxStatus.md)</sub>
