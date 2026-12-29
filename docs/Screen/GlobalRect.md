# Screen('GlobalRect') — 데스크톱 기준 전역 영역 좌표 조회

> 📘 원문 번역본: [Screen('GlobalRect') — 원문 충실 번역](../../docs-full-ko/Screen/GlobalRect.md)

데스크톱 좌표계 원점 `(0, 0)`을 기준으로 창, 텍스처, 또는 화면이 실제로 차지하는 전역 사각형 영역(`global rect`)을 반환합니다.

## 자주 쓰는 예시

```matlab
screenGlobalRect = Screen('GlobalRect', screenNumber);  % 보조 모니터 포함 데스크톱 기준 화면 위치 조회
windowGlobalRect = Screen('GlobalRect', window);        % 비전체화면 창의 데스크톱 내 실제 위치 조회
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `windowPointerOrScreenNumber` | 전역 사각형을 조회할 창 핸들, 텍스처 핸들, 또는 화면 번호 | 생략 불가 |

반환값 `rect`는 데스크톱 좌표계 원점 `(0, 0)`을 기준으로 한 실제 위치와 사각형 영역입니다.

## 주의할 점

- 보조 디스플레이(secondary display)는 미러 모드 켜짐/꺼짐 여부와 OS 디스플레이 설정의 모니터 배치에 따라 좌상단 모서리가 `(0, 0)`이 아닌 오프셋 위치로 반환됩니다.
- 전체화면(fullscreen)이 아닌 온스크린 창도 데스크톱 내 실제 위치에 맞춰 좌상단·우하단 모서리 좌표가 반환됩니다.
- 데스크톱 오프셋 없이 창 자체의 지역 좌표계 크기를 조회할 때는 `Screen('Rect')`를 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/Screen-GlobalRect](https://psychtoolbox.org/docs/Screen-GlobalRect) · 확인: 2026-12-23 · 관련: [Rect](Rect.md), [WindowSize](WindowSize.md)</sub>
