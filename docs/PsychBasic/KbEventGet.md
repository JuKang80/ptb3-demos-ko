# KbEventGet — 키보드 큐에서 가장 오래된 이벤트 꺼내기

> 📘 원문 번역본: [KbEventGet — 원문 충실 번역](../../docs-full-ko/PsychBasic/KbEventGet.md)

키보드 큐의 이벤트 버퍼에서 대기 중인 가장 오래된 이벤트 구조체와 버퍼에 남은 이벤트 수를 반환합니다.

## 자주 쓰는 예시

```matlab
[keyEvent, numRemaining] = KbEventGet([], 2.0); % 기본 큐에서 최대 2초간 이벤트 대기
if ~isempty(keyEvent) && keyEvent.Pressed == 1
    pressedKeyCode = keyEvent.Keycode;          % 눌린 키의 KbName 호환 키코드 추출
    reactionTime = keyEvent.Time - stimOnsetTime;
end
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `deviceIndex` | 이벤트를 꺼낼 키보드 큐의 장치 인덱스 | 기본 키보드 큐 조회 |
| `maxWaitTimeSecs` | 이벤트가 최소 하나 나타날 때까지 기다릴 최대 시간(초) | `0` (기다리지 않고 즉시 반환) |

대기 이벤트가 없으면 `event`는 빈 값(`[]`)으로 반환됩니다. 이벤트가 있으면 `event` 구조체에 다음 필드가 담깁니다:
- `Keycode`: 이벤트를 일으킨 키·버튼의 `KbCheck`/`KbName` 방식 키코드
- `Time`: 이벤트를 수신한 `GetSecs` 기준 시각
- `Pressed`: 키 눌림이면 `1`, 키 놓음이면 `0`
- `CookedKey`: `GetChar` 방식 유니코드 문자 코드(`double`형, 대응 문자 없음 `0`, 매핑 미지원 `-1`)

## 주의할 점

- 호출 전 반드시 `KbQueueCreate`로 부모 키보드 큐를 만들고 `KbQueueStart`로 키 이벤트 기록을 시작해야 합니다.
- **국제 키보드 배치 주의**: 비-ASCII 문자(예: 독일어 움라우트)의 `CookedKey` 변환은 OS 키보드 로케일에 의존하며, 배치가 잘못 감지되면 엉뚱한 문자로 매핑됩니다. OS 설정에서 올바른 배치를 선택한 뒤 `clear all`로 다시 시도하고, Linux/X11(KDE·GNOME)에서 GUI 설정이 반영되지 않으면 `system('setxkbmap -layout de')`처럼 `setxkbmap`으로 배치를 강제합니다.
- **GNU/Octave 유니코드 제약**: `CookedKey`는 Windows에서 UTF-16, Linux·macOS에서 UTF-32 코드로 반환됩니다. GNU/Octave(v5.1 기준)는 `double` 값 조작은 가능하지만 UTF-32 문자를 문자열 함수나 `disp`/`fprintf`로 출력하면 오동작할 수 있습니다.

---
<sub>출처: [psychtoolbox.org/docs/KbEventGet](https://psychtoolbox.org/docs/KbEventGet) · 확인: 2026-12-25 · 관련: [KbEventAvail](KbEventAvail.md), [KbEventFlush](KbEventFlush.md), [KbQueueCreate](KbQueueCreate.md), [KbQueueStart](KbQueueStart.md), [KbQueueStop](KbQueueStop.md), [KbQueueCheck](KbQueueCheck.md), [KbQueueWait](KbQueueWait.md), [KbQueueFlush](KbQueueFlush.md), [KbQueueRelease](KbQueueRelease.md)</sub>
