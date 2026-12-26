# SetImageAlpha

- **원문 URL**: https://psychtoolbox.org/docs/SetImageAlpha
- **확인 날짜**: 2026-12-26
- **번역 범위**: 공식 원문 기반 한국어 설명·요약 (이미지 행렬의 알파 평면 설정 기능, 공식 소스 경로). 단, 호출 문법(시그니처), 입력·출력 인자명, `alpha` 자료형·범위 및 `see also` 항목은 공식 단독 페이지에 미기재(`미확인`).

## 개요

`SetImageAlpha`는 이미지를 담은 행렬을 입력받아 해당 이미지의 알파 평면(alpha plane)을 지정한 값 `alpha`로 설정하는 함수입니다. (공식 경로: `Psychtoolbox/PsychAlphaBlending/SetImageAlpha.m`)

- 공식 `PsychAlphaBlending` 색인 페이지(`https://psychtoolbox.org/docs/PsychAlphaBlending`)에서는 이미지 행렬의 알파 평면을 스칼라(scalar) 값으로 설정하는 함수로 안내합니다.

## 원문 미확인 사항

- 정확한 MATLAB 호출 구문(함수 시그니처)과 입력·출력 인자 이름 및 개수: `미확인`
- 입력 이미지 행렬의 허용 차원(회색조/RGB/RGBA)과 기존 알파 평면이 없을 때의 채널 추가 여부: `미확인`
- `alpha`의 허용 값 범위(0–255 vs 0–1) 및 2D 행렬 입력 지원 여부: `미확인`
- 별도 `see also` 항목: 원문 미기재(`미확인`)

## 관련 함수

- `PsychAlphaBlending`, `MaskImageIn`, `MaskImageOut`
