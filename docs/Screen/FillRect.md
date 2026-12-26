# Screen('FillRect') — 사각형 채우기 및 화면 지우기

> 📘 원문 번역본: [Screen('FillRect') — 원문 충실 번역](../../docs-full-ko/Screen/FillRect.md)

지정한 사각형 영역 `rect`를 `color`로 채웁니다. `rect`를 생략하면 창 전체를 채워 지우며, `4행 × n열` 행렬로 여러 사각형을 한 번에 빠르게 그립니다.

## 자주 쓰는 예시

```matlab
Screen('FillRect', window, [128 128 128]);                % 창 전체를 회색으로 지우고 기본 배경색 갱신
Screen('FillRect', window, [255 0 0], stimulusRect);      % 단일 사각형 채우기
Screen('FillRect', window, rectColors, stimulusRects);    % 다중 사각형 일괄 채우기
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `windowPtr` | 사각형을 그릴 대상 창 핸들 | 생략 불가 |
| `color` | 스칼라, `[r g b]`/`[r g b a]` 벡터, 또는 다중 사각형용 `3행 × n열` / `4행 × n열` 색상 행렬 | 흰색 (`white`) |
| `rect` | 단일 사각형 좌표 또는 다중 사각형용 `4행 × n열` 행렬 (열마다 `[left; top; right; bottom]`) | 창 전체 |

## 주의할 점

- `rect`를 생략해 창 전체를 지우면 해당 창의 배경 지우기 색상(background clear color)이 지정한 색상으로 바뀝니다. 이후 `Screen('Flip')`도 이 새 배경색으로 화면을 지웁니다.
- 한 프레임에 여러 사각형을 그릴 때는 루프 대신 `rect`(`4행 × n열`)와 `color`(`3행 × n열` 또는 `4행 × n열`) 행렬로 한 번에 전달하는 것이 훨씬 빠릅니다.
- 내부를 채우지 않고 사각형 테두리만 그리려면 `Screen('FrameRect')`를 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/Screen-FillRect](https://psychtoolbox.org/docs/Screen-FillRect) · 확인: 2026-12-22 · 관련: [FrameRect](FrameRect.md), [Flip](Flip.md)</sub>
