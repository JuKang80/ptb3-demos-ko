# Screen('Rect') — 창·텍스처·화면의 로컬 영역 크기 조회

> 📘 원문 번역본: [Screen('Rect') — 원문 충실 번역](../../docs-full-ko/Screen/Rect.md)

지정한 창, 텍스처 또는 화면의 좌측 상단이 `(0, 0)`인 로컬 사각형 영역 `rect`를 반환합니다.

## 자주 쓰는 예시

```matlab
windowRect = Screen('Rect', window);          % 창에서 실제 그리기 가능한 로컬 영역 조회
textureRect = Screen('Rect', textureHandle);  % 텍스처의 로컬 크기 영역 조회
screenRect = Screen('Rect', screenNumber);    % 화면의 로컬 영역 조회
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `windowPointerOrScreenNumber` | 로컬 사각형 영역을 조회할 창 핸들, 텍스처 핸들 또는 화면 번호 | 생략 불가 |
| `realFBSize` | `0`이면 실제 그리기 가능한 유효 영역, `1`이면 창의 실제 프레임버퍼 크기 반환 (주로 PTB 내부용) | `0` |

## 주의할 점

- 반환되는 사각형은 항상 좌측 상단이 `(0, 0)`인 로컬 좌표계입니다. 다중 모니터 환경에서 전역 화면 좌표가 필요하면 `Screen('GlobalRect')`를 사용합니다.
- 인터리브 스테레오 등 특수 출력 모드에서는 실제 그리기 가능한 영역이 창 전체 크기보다 작으므로(예: 높이가 절반), 사용자 코드는 기본값(`realFBSize = 0`)으로 조회한 영역을 기준으로 자극을 배치합니다.

---
<sub>출처: [psychtoolbox.org/docs/Screen-Rect](https://psychtoolbox.org/docs/Screen-Rect) · 확인: 2026-12-23 · 관련: [GlobalRect](GlobalRect.md), [WindowSize](WindowSize.md), [DisplaySize](DisplaySize.md)</sub>
