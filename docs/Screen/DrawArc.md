# Screen('DrawArc')

- **원문 URL**: https://psychtoolbox.org/docs/Screen-DrawArc
- **확인 날짜**: 2026-12-24
- **번역 범위**: 공식 `Screen('DrawArc')` 문서 전체 요약·재구성 (사각형 내접 호 그리기, 색상·영역 기본값, 각도 측정 기준 및 관련 함수). 단, 각도 단위·선 두께·알파 색상 및 복수 호 일괄 그리기 지원 여부는 원문 미기재(`미확인`).

## 개요

`Screen('DrawArc')`는 지정한 사각형 영역 `rect` 안에 내접(inscribed)하는 호(arc)를 그립니다.

```matlab
Screen('DrawArc',windowPtr,[color],[rect],startAngle,arcAngle)
```

- **[역주]** 원문 시그니처 끝에 세미콜론(`;`)이 생략되어 있고 쉼표 뒤 공백이 없습니다. MATLAB/Octave에서는 일반 `Screen` 호출과 동일하게 세미콜론을 붙여 사용할 수 있습니다.

## 주요 인자

- **`windowPtr`**: 호를 그릴 대상 창 핸들입니다.
- **`color`** *(선택)*: 원문 그대로 각 픽셀에 기록할 CLUT 인덱스(`'color' is the clut index (scalar or [r g b] triplet)`)이며, 스칼라 또는 `[r g b]` 3원소 벡터로 지정합니다.
  - 기본값은 해당 창의 `pixelSize`에 대한 표준 CLUT 기준 **검정(black)**입니다.
  - **[역주]** 원문 첫 문장에서는 소문자 `"clut"`을, 바로 이어지는 기본값 설명에서는 대문자 `"CLUT"`을 혼용하고 있습니다. 또한 4원소 `[r g b a]`(알파 채널 포함) 입력 지원 여부는 원문에 기재되어 있지 않습니다.
- **`rect`** *(선택)*: 호가 내접할 사각형 영역입니다.
  - 기본값은 **창 전체(entire window)**입니다.
- **`startAngle`**, **`arcAngle`**: 호의 시작 각도와 호가 펼쳐지는 각도입니다.
  - 모든 각도는 **수직 방향(vertical)에서 시계 방향(clockwise)**으로 측정합니다.

## 원문 미확인 사항

- `startAngle`·`arcAngle`의 각도 단위(도(degree) vs 라디안), 기준 수직 방향(12시 방향 고정 여부) 및 음수 각도 허용 여부: `미확인`
- `[r g b a]` 4원소 색상 입력 및 여러 개의 호를 한 번에 그리는 행렬 입력 지원 여부: `미확인`
- `DrawArc`가 그리는 호의 구체적 형태(외곽선 vs 채움)와 `FrameArc`·`FillArc`와의 차이, 선 두께(pen width) 지정 가능 여부: `미확인`

## 관련 함수

- `FrameArc`, `FillArc`
