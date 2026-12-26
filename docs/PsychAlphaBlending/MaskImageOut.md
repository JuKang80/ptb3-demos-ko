# MaskImageOut

- **원문 URL**: https://psychtoolbox.org/docs/MaskImageOut
- **확인 날짜**: 2026-12-26
- **번역 범위**: 공식 원문 기반 한국어 설명·요약 (호출 문법, 0 픽셀 불투명·비영 픽셀 완전 투명 처리, 선택 인자 `alphaIn` 지정 시 동작, `see also`, 공식 소스 경로). 단, 입력 이미지 행렬의 허용 채널 수(회색조/RGB/RGBA) 및 `alphaIn` 허용 범위는 원문 미기재(`미확인`).

## 개요

`MaskImageOut`은 이미지 행렬 `m`의 알파(alpha) 값을 조정해, 값이 `0`인 픽셀은 불투명하게 만들고 `0`이 아닌 픽셀은 완전 투명하게(콘텐츠를 제외하도록) 설정한 행렬을 반환하는 함수입니다. (공식 경로: `Psychtoolbox/PsychAlphaBlending/MaskImageOut.m`)

```matlab
mMasked = MaskImageOut(m [, alphaIn])
```

- `alphaIn`을 생략하면 값이 `0`인 픽셀의 알파 값을 완전 불투명(`255`)으로, `0`이 아닌 픽셀을 완전 투명으로 설정합니다.
- 선택 인자 `alphaIn`을 지정하면 값이 `0`인 픽셀의 알파 값을 `255` 대신 `alphaIn` 불투명도로 설정합니다.

## 입력 인자 및 반환값

| 구분 | 이름 | 필수 여부 | 설명 |
|---|---|---|---|
| 입력 | `m` | 필수 | 알파 평면을 설정할 원본 이미지 행렬 |
| 입력 | `alphaIn` | 선택 | 값이 `0`인 픽셀에 부여할 알파(불투명도) 값. 생략 시 기본값 `255`(완전 불투명) |
| 출력 | `mMasked` | - | 원본 이미지 내용은 유지하되 알파 값이 조정된 이미지 행렬 |

## 원문 미확인 사항

- 입력 `m`의 허용 차원(2D 회색조, 3D RGB/RGBA) 및 다채널 이미지에서 "값이 0인 픽셀" 판정 기준: `미확인`
- `alphaIn`의 허용 자료형·범위(예: 0–255 정수 여부) 및 `mMasked`의 반환 채널 수·자료형: `미확인`

[역주] 원문 시그니처의 반환값은 `mMasked`이지만 본문에서는 `"nMasked"`로 오기되어 있습니다. 또한 두 번째 문단에서 `MaskImageOut` 대신 `MaskImageIn`으로 잘못 적혀 있고, `instead`가 `instad`로 오기되어 있습니다.

## 관련 함수

- `SetImageAlpha`, `MaskImageIn`, `AlphaDemo`
