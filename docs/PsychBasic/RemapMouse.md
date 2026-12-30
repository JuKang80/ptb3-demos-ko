# RemapMouse — 기하 보정 창의 마우스 좌표를 자극 좌표로 변환

> 📘 원문 번역본: [RemapMouse — 원문 충실 번역](../../docs-full-ko/PsychBasic/RemapMouse.md)

`PsychImaging`의 기하 표시 보정(`GeometryCorrection` 등)으로 화면과 자극 픽셀의 1:1 대응이 깨진 창에서, 마우스 커서 위치 `(xm, ym)`에 대응하는 원본 자극 픽셀 좌표 `(xo, yo)`를 계산합니다.

## 자주 쓰는 예시

```matlab
[mouseX, mouseY] = GetMouse(window);            % 창 기준 마우스 좌표 조회
[stimX, stimY] = RemapMouse(window, 'AllViews', mouseX, mouseY);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `win` | 좌표를 다시 매핑할 온스크린 창 핸들 | 필수 |
| `viewId` | 보정 대상 뷰 이름 (`PsychImaging`에서 기하 보정 설정 시 지정한 이름, 예: `'AllViews'`) | 필수 |
| `xm`, `ym` | 표시 장치 공간의 2D 마우스 좌표 (`GetMouse(window)` 반환값) | 필수 |

## 주의할 점

- `GetMouse` 호출 시 반드시 `GetMouse(window)` 형태로 창 핸들을 전달해야 특정 표시 배치와 온스크린 창 위치가 보정된 좌표를 얻을 수 있습니다.
- 대응하는 자극 픽셀이 없는 위치는 창 경계 밖(음수 또는 창 너비·높이 초과) 값을 반환합니다. 기하 보정이 비활성화된 창·뷰에서는 입력 좌표를 그대로 돌려주므로 항상 안전하게 호출할 수 있습니다.
- `PsychImaging` 이미지 처리 파이프라인 태스크가 만든 창 내부 왜곡만 보정하며, 미러링이나 특수 다중 디스플레이 배치로 인한 변환은 직접 추가 보정해야 합니다.

---
<sub>출처: [psychtoolbox.org/docs/RemapMouse](https://psychtoolbox.org/docs/RemapMouse) · 확인: 2026-12-25 · 관련: [GetMouse](GetMouse.md), [SetMouse](SetMouse.md), [PsychImaging](../PsychImaging.md)</sub>
