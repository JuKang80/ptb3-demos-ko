# Datapixx('GetTouchpixxStatus') — TOUCHPixx 터치 패널 상태 조회

> 📘 원문 번역본: [Datapixx('GetTouchpixxStatus') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Datapixx-GetTouchpixxStatus.md)

TOUCHPixx 터치 패널의 활성 여부, 현재 눌림·좌표 및 터치 로그 버퍼 상태를 담은 구조체를 반환하는 하위 명령입니다.

## 자주 쓰는 예시

```matlab
Datapixx('RegWrRd');
touchStatus = Datapixx('GetTouchpixxStatus');
newTouches = touchStatus.newLogFrames;  % 아직 읽지 않은 터치 로그 수
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `status` *(반환)* | TOUCHPixx 설정·현재 상태·로그 버퍼 구조체 | — |
| `status.enabled` / `touchPanelMode` / `stabilizeDuration` | 활성화 여부(`1`/`0`), 패널 유형(`0`=저항식, `1`=정전식), 터치 인식 안정화 시간(초) | — |
| `status.isPressed` / `touchX` / `touchY` | 현재 눌림 여부(`1`/`0`), 현재 정규화 터치 X·Y 좌표 | — |
| `status.logRunning` / `logContinuous` | RAM 버퍼 로깅 실행 여부(`1`/`0`), 200Hz 연속 로깅 여부(`1`=연속, `0`=눌림/해제만) | — |
| `status.bufferBaseAddress` / `bufferSize` / `numBufferFrames` | 로그 버퍼 시작 주소, 크기(바이트), 전체 샘플 수 | — |
| `status.currentWriteFrame` / `currentReadFrame` / `newLogFrames` / `numLogUnderflows` | 다음 쓰기 프레임, 다음 읽기 프레임, 읽기 가능 프레임 수(`write - read`), `ReadTouchpixxLog` 언더플로 누적 횟수 | — |

## 주의할 점

- 최신 터치 상태와 `newLogFrames`를 얻으려면 호출 직전에 `RegWrRd`를 실행합니다.
- `ReadTouchpixxLog`로 읽을 프레임 수는 `touchStatus.newLogFrames`를 넘기지 않아야 언더플로를 피할 수 있습니다(예제: `Touchpixx*Demo`).

---
<sub>출처: [psychtoolbox.org/docs/Datapixx-GetTouchpixxStatus](https://psychtoolbox.org/docs/Datapixx-GetTouchpixxStatus) · 확인: 2026-12-23 · 관련: [Datapixx](Datapixx.md), [Datapixx('EnableTouchpixx')](Datapixx-EnableTouchpixx.md), [Datapixx('GetTouchpixxCoordinates')](Datapixx-GetTouchpixxCoordinates.md), [Datapixx('SetTouchpixxLog')](Datapixx-SetTouchpixxLog.md), [Datapixx('ReadTouchpixxLog')](Datapixx-ReadTouchpixxLog.md)</sub>
