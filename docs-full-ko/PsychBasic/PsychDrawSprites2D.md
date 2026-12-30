# PsychDrawSprites2D — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/PsychDrawSprites2D
> 확인 날짜: 2026-12-31
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [PsychDrawSprites2D — 작은 텍스처를 여러 위치에 한꺼번에 그리기](../../docs/PsychBasic/PsychDrawSprites2D.md)

---

##### > Psychtoolbox > PsychBasic

`Screen('DrawDots')`와 유사한 문법으로 작은 텍스처를 여러 위치에 그립니다.

```matlab
PsychDrawSprites2D(windowPtr, spriteTex, xy [, spriteScale=1][, spriteAngle=0][, spriteColor=white][, center2D=[0,0]][, spriteShader]);
```

이 함수는 기본적으로 `'DrawDots'`와 유사하게 동작하지만, 깔끔한 둥근 점 대신 깔끔한 작은 텍스처 이미지의 복사본 여러 개를 각각 개별적으로 색상 지정, 크기 조절, 배치, 셰이딩 및 회전하여 그립니다.

이는 한 번에 여러 텍스처를 그리기 위한 더 저수준이고 유연한 명령인 `Screen('DrawTextures')`를 감싼 편의 래퍼(convenience wrapper) 함수입니다.

- `'windowPtr'`: 대상 창입니다.
- `'spriteTex'`: 그릴 텍스처입니다.
- `'xy'`: 그려질 텍스처들의 중심 x, y 좌표를 담은 2행 행렬입니다.
- `'center2D'`: 이 좌표들에 더할 선택적 오프셋입니다.
- `'spriteScale'`: 전역 또는 스프라이트별 크기 배율(scaling factor)입니다.
- `'spriteAngle'`: 전역 또는 스프라이트별 회전 각도입니다.
- `'spriteColor'`: 전역 또는 스프라이트별 1행, 3행 또는 4행 색상 행렬입니다.
- `'spriteShader'`: 셰이딩된 그리기를 위한 셰이더 핸들입니다.

옵션에 대한 자세한 도움말은 `Screen DrawTextures?`를, 유사한 문법에 대해서는 `Screen DrawDots?`를 참고합니다. 사용 예시는 `DotDemo.m` 또는 `DotDemo(1)`을 참고합니다.

---

- 원문 파일 경로: `Psychtoolbox/PsychBasic/PsychDrawSprites2D.m`
