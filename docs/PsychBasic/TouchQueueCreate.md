# TouchQueueCreate — 터치 입력 이벤트 큐 생성

> 📘 원문 번역본: [TouchQueueCreate — 원문 충실 번역](../../docs-full-ko/PsychBasic/TouchQueueCreate.md)

터치스크린, 태블릿, 터치패드 등 터치 입력 장치로부터 이벤트를 수집할 터치 큐를 생성합니다.

## 자주 쓰는 예시

```matlab
touchDevices = GetTouchDeviceIndices;
touchDeviceIndex = touchDevices(1);
TouchQueueCreate(window, touchDeviceIndex);     % 온스크린 창과 연결된 터치 큐 생성
TouchQueueStart(touchDeviceIndex);              % 터치 이벤트 수집 시작
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `windowHandle` | 터치 입력을 수신할 대상 `Screen` 온스크린 창 핸들 | 필수 |
| `deviceNumber` | 터치 입력 장치 핸들 (`GetTouchDeviceIndices`로 조회) | 필수 |
| `numSlots` | 큐에 저장할 최대 터치 이벤트 슬롯 수 | `100000` |
| `numValuators` | 이벤트당 저장할 추가 터치 장치 속성(valuator) 개수 | `auto` (장치 기본값) |
| `keyList` | 터치 장치의 물리·가상 버튼 입력 허용 목록 (`KbQueueCreate` 형식 참고) | `all` (모든 버튼 허용) |
| `flags` | 선택적 동작 플래그 (현재 미사용) | `0` |

## 주의할 점

- **큐 오버플로 주의**: `TouchEventGet`이나 `TouchEventFlush`로 주기적으로 비우지 않아 쌓인 이벤트가 `numSlots`를 넘기면 새 이벤트 저장이 중단되고 데이터가 유실됩니다.
- **호출 순서**: 큐를 생성한 뒤 `TouchQueueStart`로 수집을 시작하고, `TouchEventAvail`·`TouchEventGet`·`TouchEventFlush`로 이벤트를 처리한 다음 `TouchQueueStop`과 `TouchQueueRelease`로 정리합니다.
- `TouchEventGet`과 달리 `TouchQueueCreate`는 첫 번째 인자가 `windowHandle`, 두 번째 인자가 `deviceNumber`입니다.

---
<sub>출처: [psychtoolbox.org/docs/TouchQueueCreate](https://psychtoolbox.org/docs/TouchQueueCreate) · 확인: 2026-12-25 · 관련: [GetTouchDeviceIndices](../PsychHardware/GetTouchDeviceIndices.md), [TouchQueueStart](TouchQueueStart.md), [TouchQueueStop](TouchQueueStop.md), [TouchQueueRelease](TouchQueueRelease.md), [TouchEventAvail](TouchEventAvail.md), [TouchEventGet](TouchEventGet.md), [TouchEventFlush](TouchEventFlush.md), [KbQueueCreate](KbQueueCreate.md)</sub>
