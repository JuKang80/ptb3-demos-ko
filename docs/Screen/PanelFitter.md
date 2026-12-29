# Screen('PanelFitter') — 내장 패널 피터 영역·회전 설정

> 📘 원문 번역본: [Screen('PanelFitter') — 원문 충실 번역](../../docs-full-ko/Screen/PanelFitter.md)

내장 패널 피터(panel fitter)의 소스·목적지 사각형과 출력 회전 파라미터를 조회하거나 변경하고, 이전 파라미터 벡터 `oldParams`를 반환합니다.

## 자주 쓰는 예시

```matlab
currentParams = Screen('PanelFitter', window);                                  % 현재 패널 피터 설정 조회
newParams = [0 0 1280 720, 0 0 1920 1080, 0, 0, 0];                             % 소스·목적지 영역과 회전(0) 지정
oldParams = Screen('PanelFitter', window, newParams);                           % 새 패널 피터 설정 적용
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `windowPtr` | 패널 피터 설정을 조회·변경할 대상 창 핸들 | 생략 불가 |
| `newParams` | `[srcX0, srcY0, srcX1, srcY1, dstX0, dstY0, dstX1, dstY1, angle, rotCX, rotCY]` 형식의 11원소 벡터 (`angle`, `rotCX`, `rotCY` 생략 시 `0`) | 현재 파라미터 조회만 수행 |

파라미터 벡터 구성:
- `srcX0, srcY0, srcX1, srcY1` · `dstX0, dstY0, dstX1, dstY1`: 스케일 블릿(blit)에 사용할 소스 사각형과 목적지 사각형의 좌상단·우하단 꼭짓점입니다.
- `angle` · `rotCX, rotCY`: 출력 이미지 회전 각도와 회전 중심 좌표이며 생략하면 모두 `0`(회전 없음)으로 간주합니다.

## 주의할 점

- 소스 프레임버퍼 크기는 `Screen('OpenWindow')`의 `clientRect`, 목적지 프레임버퍼 크기는 `rect`로 결정합니다. 기본 동작은 소스를 목적지 전체에 맞춰 늘리므로, 두 버퍼의 종횡비를 미리 맞추지 않으면 화면 비율이 왜곡될 수 있습니다.
- `Screen('PanelFitter')`를 직접 호출하기보다 `PsychImaging()`의 `'UsePanelFitter'` 같은 상위 수준 설정 루틴을 사용하는 편이 일반적입니다.

---
<sub>출처: [psychtoolbox.org/docs/Screen-PanelFitter](https://psychtoolbox.org/docs/Screen-PanelFitter) · 확인: 2026-12-25 · 관련: [OpenWindow](OpenWindow.md), [PsychImaging](../PsychImaging.md)</sub>
