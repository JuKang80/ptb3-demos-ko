# ShowCursor — 마우스 커서 다시 표시 및 모양 변경

> 📘 원문 번역본: [ShowCursor — 원문 충실 번역](../../docs-full-ko/PsychBasic/ShowCursor.md)

`HideCursor`로 숨긴 마우스 커서를 다시 표시하고, 필요하면 커서 모양도 함께 바꿉니다.

## 자주 쓰는 예시

```matlab
ShowCursor('Arrow', window);                    % 온스크린 창에서 표준 화살표 커서 표시
ShowCursor('CrossHair', window);                % 십자선 커서로 모양 변경
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `type` | 커서 모양 이름(`'Arrow'`, `'CrossHair'`, `'Hand'`, `'SandClock'`, `'TextCursor'`) 또는 OS별 정수 코드 | 선택 |
| `screenidOrWindow` | 적용할 화면 번호 또는 온스크린 창 핸들 (이식성을 위해 명시 권장) | `0` |
| `mouseid` | 제어할 마우스 커서 ID (다중 커서 지원 환경 전용) | 선택 |

반환값 `oldType`은 PTB-3에서 이전 커서 타입 조회를 지원하지 않아 하위 호환성 유지용으로 항상 `0`을 반환합니다.

## 주의할 점

- **온스크린 창 위에서만 확실히 적용**: 커서가 열린 온스크린 창 위에 있지 않고 다른 데스크톱 UI와 상호작용 중이면 표시나 모양 변경이 적용되지 않을 수 있습니다.
- **문자열 이름 사용 권장**: 정수 코드 매핑은 운영체제마다 다르므로(macOS `0/4/5/10`, Windows `0~13`, Linux X11 `0~152+` `X11/cursorfont.h` 참조) 이식성을 위해 문자열 이름을 사용합니다. 단, `'SandClock'`은 macOS에서 지원되지 않습니다.
- 다중 마우스 커서 제어(`mouseid`)는 Linux X-Server 1.7 이상 및 최신 Wayland 백엔드에서 지원되며, Wayland 백엔드에서는 추가 사용자 정의 커서 이름 문자열도 지정할 수 있습니다.

---
<sub>출처: [psychtoolbox.org/docs/ShowCursor](https://psychtoolbox.org/docs/ShowCursor) · 확인: 2026-12-25 · 관련: [HideCursor](HideCursor.md), [SetMouse](SetMouse.md), [GetMouse](GetMouse.md)</sub>
