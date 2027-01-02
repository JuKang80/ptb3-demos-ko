# Gamepad('GetHatRawMapping') — 게임패드 햇(hat) 고속 원시 매핑 조회

시간에 민감한 실험 루프에서 게임패드 방향 패드(hat switch) 상태를 최소 지연으로 직접 읽기 위한 원시(raw) 매핑 정보를 조회합니다.

## 자주 쓰는 예시

```matlab
Gamepad                           % 내장 전체 하위 명령 도움말 확인
Gamepad('GetHatRawMapping?')      % 해당 하위 명령 상세 사용법 출력
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `subcommand` | `'GetHatRawMapping'` 하위 명령과 장치·햇 식별 인자(상세 구문은 `Gamepad` 내장 도움말 참조) | 명령별 필수 |

## 주의할 점

- 일반 햇 상태 조회보다 인터페이스는 다소 번거롭지만 매우 빠른 폴링이 필요할 때 사용합니다.
- 상세 인자 형식은 MATLAB 명령 창에 `Gamepad`를 입력해 내장 도움말로 확인합니다.

---
<sub>출처: [psychtoolbox.org/docs/Gamepad](https://psychtoolbox.org/docs/Gamepad) · 확인: 2026-12-25 · 관련: [Gamepad](Gamepad.md), [Gamepad('GetButtonRawMapping')](Gamepad-GetButtonRawMapping.md), [Gamepad('GetAxisRawMapping')](Gamepad-GetAxisRawMapping.md), [GetGamepadIndices](GetGamepadIndices.md)</sub>
