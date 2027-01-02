# Gamepad('Unplug') — USB 게임패드 재연결 시 상태 초기화

USB 게임패드를 분리하거나 새로 연결한 뒤 다음 `Gamepad` 호출이 바뀐 하드웨어 구성을 인식하도록 내부 상태를 초기화합니다.

## 자주 쓰는 예시

```matlab
Gamepad('Unplug');   % USB 재연결 후 장치 캐시 초기화
% macOS 외 환경에서는 clear all 사용 권장
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(인자 없음)* | 캐시된 USB 게임패드 장치 구성을 초기화 | — |

## 주의할 점

- macOS가 아닌 운영체제에서는 `Gamepad('Unplug')`가 안정적으로 동작하지 않으므로, USB 장치를 뺐다 꽂은 뒤에는 `clear all`을 호출하는 편이 안전합니다.

---
<sub>출처: [psychtoolbox.org/docs/Gamepad](https://psychtoolbox.org/docs/Gamepad) · 확인: 2026-12-25 · 관련: [Gamepad](Gamepad.md), [GetGamepadIndices](GetGamepadIndices.md), [PsychGamepad](PsychGamepad.md)</sub>
