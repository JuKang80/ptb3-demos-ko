# GetMouseWheel — 마우스 휠 이동량 조회

> 📘 원문 번역본: [GetMouseWheel — 원문 충실 번역](../../docs-full-ko/PsychBasic/GetMouseWheel.md)

직전 호출 이후 휠 마우스의 휠 위치가 얼마나 변했는지 휠 클릭(wheel clicks) 단위로 반환합니다.

## 자주 쓰는 예시

```matlab
wheelDelta = GetMouseWheel;                     % 첫 번째 휠 마우스의 휠 변화량 조회
wheelDelta = GetMouseWheel(mouseIndex);         % 지정한 장치 인덱스의 휠 변화량 조회
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `mouseIndex` | 조회할 휠 마우스의 장치 인덱스 | 감지된 첫 번째 실제 휠 마우스 조회 |

## 주의할 점

- **Windows 미지원**: MS-Windows에서는 지원되지 않으며 호출 시 오류로 실패합니다.
- **macOS 내부 큐 오버플로 주의**: macOS에서는 `PsychHID`로 저수준 접근하므로 모든 휠 마우스에서 동작하지 않을 수 있고, 충분히 자주 호출하지 않으면 OS 내부 큐가 넘쳐 일부 휠 이동이 누락됩니다(OS X 10.4.11 기준 최대 10개 이산 이동만 보관).
- Linux에서는 `GetMouse`의 추가 `valuators`에서 마우스 휠 축을 찾아 이전 위치와 비교해 `wheelDelta`를 계산합니다.

---
<sub>출처: [psychtoolbox.org/docs/GetMouseWheel](https://psychtoolbox.org/docs/GetMouseWheel) · 확인: 2026-12-25 · 관련: [GetClicks](GetClicks.md), [GetMouseIndices](../PsychHardware/GetMouseIndices.md), [GetMouse](GetMouse.md), [SetMouse](SetMouse.md), [ShowCursor](ShowCursor.md), [HideCursor](HideCursor.md)</sub>
