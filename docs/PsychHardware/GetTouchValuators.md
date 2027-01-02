# GetTouchValuators — 터치 이벤트의 원시 valuator 값 의미 해석

> 📘 원문 번역본: [GetTouchValuators — 원문 충실 번역](../../docs-full-ko/PsychHardware/GetTouchValuators.md)

`TouchEventGet`으로 받은 터치 이벤트에 `deviceInfo`의 매핑 정보를 적용해 압력, 거리, 접촉 타원 크기, 회전 각도 등의 필드를 추가합니다.

## 자주 쓰는 예시

```matlab
deviceInfo = GetTouchDeviceInfo(touchDevice);
evt = TouchEventGet(touchDevice, window);
if ~isempty(evt)
    evt = GetTouchValuators(evt, deviceInfo);
end
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `event` | `TouchEventGet`이 반환한 터치 이벤트 구조체 | 필수 |
| `deviceInfo` | 스크립트 시작 시 `GetTouchDeviceInfo(deviceIndex)`로 얻은 장치 정보 구조체 | 필수 |
| `event` *(반환)* | `RawX`, `RawY`, `ToolX`, `ToolY`, `ToolType`, `Pressure`(0~1), `Distance`(0~1), `TouchMajor`/`TouchMinor`, `WidthMajor`/`WidthMinor`, `Orientation`(도) 등이 추가된 구조체 | — |

## 주의할 점

- 어떤 확장 필드가 채워지는지는 운영체제·디스플레이 서버와 터치 하드웨어 조합에 따라 다릅니다.
- `Pressure`나 `Distance`를 제공하지 않는 장치에서는 `TouchMajor/WidthMajor`와 `TouchMinor/WidthMinor` 비율로 접촉 강도를 근사할 수 있습니다.
- `Orientation`은 양의 y축(위쪽)이 `0`도이며 양수는 시계 방향, 음수는 반시계 방향 회전입니다.

---
<sub>출처: [psychtoolbox.org/docs/GetTouchValuators](https://psychtoolbox.org/docs/GetTouchValuators) · 확인: 2026-12-23 · 관련: [GetTouchDeviceInfo](GetTouchDeviceInfo.md), [GetTouchDeviceIndices](GetTouchDeviceIndices.md), [TouchEventGet](../PsychBasic/TouchEventGet.md)</sub>
