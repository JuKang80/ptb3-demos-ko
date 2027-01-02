# Gamepad('GetButtonRawMapping') — 게임패드 버튼 고속 원시 매핑 조회

시간에 민감한 실험 루프에서 게임패드 버튼 상태를 최소 지연으로 직접 읽기 위한 원시(raw) 매핑 정보를 조회합니다.

## 자주 쓰는 예시

```matlab
Gamepad                             % 내장 전체 하위 명령 도움말 확인
Gamepad('GetButtonRawMapping?')     % 해당 하위 명령 상세 사용법 출력
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `subcommand` | `'GetButtonRawMapping'` 하위 명령과 장치·버튼 식별 인자(상세 구문은 `Gamepad` 내장 도움말 참조) | 명령별 필수 |

## 주의할 점

- 일반 버튼 상태 조회도 고속으로 최적화되어 있으나, 추가 오버헤드까지 줄여야 할 때 원시 매핑을 활용합니다.
- `Gamepad`는 Linux/X11과 macOS에서만 동작합니다.

---
<sub>출처: [psychtoolbox.org/docs/Gamepad](https://psychtoolbox.org/docs/Gamepad) · 확인: 2026-12-25 · 관련: [Gamepad](Gamepad.md), [Gamepad('GetAxisRawMapping')](Gamepad-GetAxisRawMapping.md), [Gamepad('GetHatRawMapping')](Gamepad-GetHatRawMapping.md), [GetGamepadIndices](GetGamepadIndices.md)</sub>
