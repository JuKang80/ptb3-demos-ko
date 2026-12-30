# PsychDrawSprites2D — 작은 텍스처를 여러 위치에 한꺼번에 그리기

> 📘 원문 번역본: [PsychDrawSprites2D — 원문 충실 번역](../../docs-full-ko/PsychBasic/PsychDrawSprites2D.md)

`Screen('DrawDots')`와 유사한 문법으로 작은 텍스처 복사본 여러 개를 지정 좌표에 한 번에 그립니다. 저수준 명령인 `Screen('DrawTextures')`를 간편하게 감싼 편의 래퍼 함수입니다.

## 자주 쓰는 예시

```matlab
spriteCoords = [-100, 0, 100; -50, 0, 50];      % 2xN 중심 (x, y) 좌표 행렬
PsychDrawSprites2D(window, spriteTexture, spriteCoords, 1.0, 0, [255; 255; 255], [centerX, centerY]);
Screen('Flip', window);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `windowPtr` | 그리기를 수행할 대상 창 핸들 | 필수 |
| `spriteTex` | 그릴 텍스처 핸들 | 필수 |
| `xy` | 각 스프라이트 중심 `(x, y)` 좌표를 담은 2행 행렬 | 필수 |
| `spriteScale` | 전역 또는 스프라이트별 크기 배율 | `1` |
| `spriteAngle` | 전역 또는 스프라이트별 회전 각도 | `0` |
| `spriteColor` | 전역 또는 스프라이트별 1행·3행·4행 색상 행렬 | `white` |
| `center2D` | `xy` 좌표에 더할 2D 오프셋 | `[0, 0]` |
| `spriteShader` | 셰이딩 그리기에 사용할 셰이더 핸들 | 선택 |

## 주의할 점

- 둥근 점 대신 작은 텍스처마다 색상·크기 배율·회전·셰이더를 개별 제어할 수 있으며, 더 세밀한 제어가 필요하면 `Screen('DrawTextures')`를 직접 호출합니다.
- 세부 옵션과 실제 사용 예제는 `Screen DrawTextures?`·`Screen DrawDots?` 도움말 및 `DotDemo(1)` 실행 결과에서 확인할 수 있습니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychDrawSprites2D](https://psychtoolbox.org/docs/PsychDrawSprites2D) · 확인: 2026-12-25 · 관련: [DrawTextures](../Screen/DrawTextures.md), [DrawDots](../Screen/DrawDots.md), [DotDemo](../PsychDemos/DotDemo.md)</sub>
