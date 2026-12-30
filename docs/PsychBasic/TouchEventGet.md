# TouchEventGet — 터치 큐에서 가장 오래된 이벤트 꺼내기

> 📘 원문 번역본: [TouchEventGet — 원문 충실 번역](../../docs-full-ko/PsychBasic/TouchEventGet.md)

지정한 터치 큐의 이벤트 버퍼에서 가장 오래된 터치 이벤트 구조체(`event`)를 꺼내고, 큐에 남아 있는 이벤트 개수(`nremaining`)를 반환합니다.

## 자주 쓰는 예시

```matlab
[touchEvent, numRemaining] = TouchEventGet(touchDeviceIndex, window, 1.0);
if ~isempty(touchEvent) && touchEvent.Type == 2
    touchX = touchEvent.MappedX;                % 온스크린 창 기준 새 터치 시작 X 좌표
    reactionTime = touchEvent.Time - stimOnsetTime;
end
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `deviceIndex` | 이벤트를 꺼낼 터치 입력 장치 인덱스 | 필수 |
| `windowHandle` | 상대 좌표(`MappedX`, `MappedY`) 계산 기준이 될 온스크린 창 핸들 | 필수 |
| `maxWaitTimeSecs` | 이벤트가 최소 하나 들어올 때까지 기다릴 최대 시간(초) | `0` (기다리지 않고 즉시 빈 `event` 반환) |

대기 이벤트가 있으면 `event` 구조체에 `Type`(`0` 버튼, `1` 단일 이동, `2` 새 터치 시작, `3` 이동, `4` 터치 종료, `5` 데이터 유실), `X`/`Y`, `NormX`/`NormY`, `MappedX`/`MappedY`, `Time`(`GetSecs` 시각), `Keycode`(활성 터치 고유 ID), `Pressed`, `Motion` 필드가 담깁니다.

## 주의할 점

- **인자 순서 주의**: `TouchQueueCreate(windowHandle, deviceNumber)`와 달리 `TouchEventGet(deviceIndex, windowHandle, ...)`는 장치 인덱스가 첫 번째, 창 핸들이 두 번째입니다.
- **OS별 `X`, `Y` 원점 차이**: Windows와 Linux X11에서는 `X`, `Y` 원점이 화면 왼쪽 상단이지만, Linux Wayland에서는 온스크린 창 왼쪽 상단입니다. OS와 무관하게 창 기준 상대 좌표가 필요하면 `MappedX`, `MappedY`를 사용합니다.
- **데이터 유실(`Type == 5`) 대응**: 다른 앱이나 시스템 터치 제스처가 입력을 가로채면 `Type == 5` 이벤트가 발생합니다. 약 1초 대기 후 `TouchEventFlush`로 남은 이벤트를 비우고 해당 시행을 무효 처리하며, 시스템 터치 제스처 기능을 꺼서 재발을 막습니다.

---
<sub>출처: [psychtoolbox.org/docs/TouchEventGet](https://psychtoolbox.org/docs/TouchEventGet) · 확인: 2026-12-25 · 관련: [TouchQueueCreate](TouchQueueCreate.md), [TouchQueueStart](TouchQueueStart.md), [TouchQueueStop](TouchQueueStop.md), [TouchQueueRelease](TouchQueueRelease.md), [TouchEventAvail](TouchEventAvail.md), [TouchEventFlush](TouchEventFlush.md)</sub>
