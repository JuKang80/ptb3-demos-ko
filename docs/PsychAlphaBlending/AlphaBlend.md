# AlphaBlend

- **원문 URL**: https://psychtoolbox.org/docs/AlphaBlend
- **확인 날짜**: 2026-12-26
- **번역 범위**: 공식 원문 기반 한국어 설명·요약 (호출 문법, `Screen` 알파 블렌딩 시뮬레이션 목적, `see also`, 공식 소스 경로). 단, 입력 행렬의 허용 차원·자료형·값 범위 및 지원하는 블렌딩 팩터 문자열 전체 목록은 이 단독 페이지에 미기재(`미확인`).

## 개요

`AlphaBlend`는 `Screen`이 창(window)에서 수행하는 OpenGL 알파 블렌딩(alpha blending) 결과를 MATLAB 행렬 연산으로 시뮬레이션해 일치하는 결과 이미지를 계산하는 함수입니다. (공식 경로: `Psychtoolbox/PsychAlphaBlending/AlphaBlend.m`)

```matlab
newImage = AlphaBlend(sourceFactorStr, destinationFactorStr, sourceImage, destinationImage)
```

## 입력 인자 및 반환값

| 구분 | 이름 | 필수 여부 | 설명 |
|---|---|---|---|
| 입력 | `sourceFactorStr` | 필수 | 소스(source) 이미지에 적용할 OpenGL 알파 블렌딩 팩터 문자열 |
| 입력 | `destinationFactorStr` | 필수 | 대상(destination) 이미지에 적용할 OpenGL 알파 블렌딩 팩터 문자열 |
| 입력 | `sourceImage` | 필수 | 새로 그려지는 소스 이미지 행렬 |
| 입력 | `destinationImage` | 필수 | 기존에 그려져 있는 대상 이미지 행렬 |
| 출력 | `newImage` | - | `Screen`의 알파 블렌딩 결과와 대응하도록 계산된 합성 이미지 행렬 |

## 원문 미확인 사항

- `sourceImage`와 `destinationImage`의 허용 채널 수(예: RGB, RGBA), 자료형(`uint8` vs `double`), 값 범위(0–255 vs 0–1): `미확인`
- 허용되는 `sourceFactorStr`·`destinationFactorStr` 전체 문자열 목록 및 내부 반올림/클램핑(clamping) 세부 규칙: `미확인` (참고: `PsychAlphaBlending` 색인 페이지에는 `GL_ZERO`, `GL_ONE`, `GL_SRC_ALPHA`, `GL_ONE_MINUS_SRC_ALPHA` 등 11개의 OpenGL 블렌딩 상수가 열거되어 있음)

[역주] 원문 본문에 `"in a a window"`처럼 관사 `a`가 중복 표기되어 있습니다.

## 관련 함수

- `PsychAlphaBlending`
