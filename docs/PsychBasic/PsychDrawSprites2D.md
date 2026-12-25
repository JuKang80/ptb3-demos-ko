# PsychDrawSprites2D

- **원문 URL**: https://psychtoolbox.org/docs/PsychDrawSprites2D
- **확인 날짜**: 2026-12-25
- **번역 범위**: 공식 `PsychDrawSprites2D` 문서 전체 요약·재구성 (함수 시그니처, `Screen('DrawDots')` 유사 구문 및 `Screen('DrawTextures')` 편의 래퍼 성격, 각 인자의 역할과 기본값, 참고 도움말 및 `DotDemo` 예제 안내). 단, `spriteShader` 생략 시 기본값, `spriteTex` 다중 텍스처 벡터 지원 여부, `spriteAngle` 단위·방향 및 `spriteColor` 기본값 `white`의 구체적 수치 매핑은 원문 미기재(`미확인`).

## 개요

`PsychDrawSprites2D`는 작은 **텍스처**를 여러 위치에 한꺼번에 그리는 함수로, `Screen('DrawDots')`와 유사한 구문을 제공합니다. (공식 경로: `Psychtoolbox/PsychBasic/PsychDrawSprites2D.m`)

```matlab
PsychDrawSprites2D(windowPtr, spriteTex, xy [, spriteScale=1][, spriteAngle=0][, spriteColor=white][, center2D=[0,0]][, spriteShader]);
```

- 기본적으로 `Screen('DrawDots')`와 비슷하게 동작하지만, 둥근 점 대신 작은 **텍스처** 이미지의 복사본 여러 개를 그리며 각 복사본에 개별적으로 색상, 크기 배율, 위치, 셰이딩(**셰이더**), 회전을 지정할 수 있습니다.
- 여러 **텍스처**를 한 번에 그리는 더 저수준이고 유연한 명령인 `Screen('DrawTextures')`를 감싼 편의 래퍼(convenience wrapper)입니다.
- 원문 그대로 첫 문장은 `"Draw little texture in multiple places, with a similar syntax as Screen('DrawDots')."`로 기술되어 있습니다.
- **[역주]** 원문 첫 문장 `"Draw little texture"`에서 가산명사 `texture` 앞에 관사(`a little texture`)가 빠졌거나 복수형(`little textures`)이 누락되어 있습니다.

## 인자

| 인자 | 기본값 | 설명 |
|---|---|---|
| `windowPtr` | (필수) | 그리기를 수행할 대상 창 핸들 |
| `spriteTex` | (필수) | 그릴 **텍스처** 핸들 |
| `xy` | (필수) | 그려질 **텍스처**들의 중심 `(x, y)` 좌표를 담은 `2`행 행렬(2-row matrix) |
| `spriteScale` | `1` (선택) | 전역 또는 스프라이트별 크기 배율(scaling factor) |
| `spriteAngle` | `0` (선택) | 전역 또는 스프라이트별 회전 각도(rotation angle) |
| `spriteColor` | `white` (선택) | 전역 또는 스프라이트별 `1`행, `3`행, 또는 `4`행 색상 행렬 |
| `center2D` | `[0,0]` (선택) | `xy` 위치에 더하는 선택적 2D 좌표 오프셋 |
| `spriteShader` | `미확인` (선택) | 셰이딩 그리기에 사용할 **셰이더** 핸들 |

- **[역주]** 원문 인자 설명에서 다음 사소한 표기 불일치가 있습니다: (1) `spriteScale`·`spriteAngle`은 하이픈을 붙여 `"per-sprite"`로 표기한 반면 `spriteColor`는 `"per sprite"`로 띄어 썼습니다. (2) 시그니처 순서는 `xy, spriteScale, spriteAngle, spriteColor, center2D, spriteShader`이지만, 본문 설명에서는 `center2D`가 `xy` 바로 뒤에 서술되어 있습니다.

## 참고 도움말 및 예제

- 옵션에 대한 자세한 도움말은 `Screen DrawTextures?`를, 유사한 구문 안내는 `Screen DrawDots?`를 참고하세요.
- 실제 사용 예제는 `DotDemo.m` 또는 `DotDemo(1)` 실행을 통해 확인할 수 있습니다.

## 원문 미확인 사항

- `spriteShader` 인자를 생략했을 때의 내부 기본값(`[]` 또는 `0` 여부): `미확인`
- `spriteTex`로 단일 **텍스처** 핸들 외에 스프라이트별 **텍스처** 핸들 벡터를 전달할 수 있는지 여부: `미확인`
- `spriteAngle`의 단위(도 degree vs 라디안 radian)와 회전 방향(시계/반시계), `spriteColor` 기본값 `white`가 창의 색상 범위(`ColorRange`)에 연동되는지 여부: `미확인`
- `xy`, `spriteScale`, `spriteAngle`, `spriteColor`의 열 수가 일치하지 않을 때의 오류 처리 동작: `미확인`

## 관련 함수

- 원문 하단에 별도 `See also` 섹션은 기재되어 있지 않습니다(`미확인`). (본문에서 `Screen('DrawTextures')`, `Screen('DrawDots')`, `DotDemo` 언급)
