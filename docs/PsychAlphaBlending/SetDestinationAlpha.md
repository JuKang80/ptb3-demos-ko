# SetDestinationAlpha

- **원문 URL**: https://psychtoolbox.org/docs/SetDestinationAlpha
- **확인 날짜**: 2026-12-26
- **번역 범위**: 공식 원문 기반 한국어 설명·요약 (호출 문법, `destinationFactorStr`에 맞춘 대상 알파 값 배치 동작, `SetSourceAlpha`와 알파 저장 평면 공유 시 덮어쓰기 주의사항, OpenGL 알파 블렌딩 정밀도 테스트 용도, `see also`, 공식 소스 경로). 단, 허용되는 `alpha` 형태(스칼라/행렬) 및 지원하는 모든 `destinationFactorStr` 목록은 원문 미기재(`미확인`).

## 개요

`SetDestinationAlpha`는 지정한 OpenGL 대상 블렌딩 팩터(`destinationFactorStr`)로 알파 블렌딩을 수행할 때 원하는 `alpha` 값이 대상 알파로 선택되도록, 소스 이미지 또는 대상 이미지의 적절한 위치에 `alpha`를 삽입하는 함수입니다. (공식 경로: `Psychtoolbox/PsychAlphaBlending/SetDestinationAlpha.m`)

```matlab
[newSourceMat, newDestinationMat] = SetDestinationAlpha(destinationFactorStr, alpha, sourceImage, destinationImage)
```

- 주로 OpenGL 알파 블렌딩 정밀도를 테스트하는 용도로 활용됩니다.

## 입력 인자 및 반환값

| 구분 | 이름 | 필수 여부 | 설명 |
|---|---|---|---|
| 입력 | `destinationFactorStr` | 필수 | 대상(destination) 알파 선택 규칙을 지정하는 OpenGL 블렌딩 팩터 문자열 |
| 입력 | `alpha` | 필수 | 대상 알파로 사용되도록 삽입할 알파 값 |
| 입력 | `sourceImage` | 필수 | 소스 이미지 행렬 |
| 입력 | `destinationImage` | 필수 | 대상 이미지 행렬 |
| 출력 | `newSourceMat` | - | 필요 시 알파가 갱신된 소스 이미지 행렬 |
| 출력 | `newDestinationMat` | - | 필요 시 알파가 갱신된 대상 이미지 행렬 |

## `SetSourceAlpha`와의 상호작용 주의사항

- 소스 팩터 문자열과 대상 팩터 문자열의 일부 조합에서는 `SetDestinationAlpha`가 뒤이어 호출한 `SetSourceAlpha` 결과를 무효화하거나, 반대로 이전 `SetSourceAlpha` 설정을 덮어쓸 수 있습니다.
- 이는 두 팩터가 서로 다른 알파 값을 원하면서도 **동일한 이미지 평면(저장 위치)**을 참조할 때 발생합니다.
- 예를 들어 소스 알파와 대상 알파 모두 소스 알파 평면(`GL_SRC_ALPHA`)을 사용하도록 설정된 경우, 소스 알파를 `0`으로 바꾸면 같은 평면을 공유하는 대상 알파도 `0`으로 함께 바뀝니다.

## 원문 미확인 사항

- `alpha`가 스칼라만 허용하는지 2D 행렬도 허용하는지 여부 및 값 범위(0–255 vs 0–1): `미확인`
- 상수 팩터(`GL_ZERO`, `GL_ONE`)나 색상 팩터(`GL_SRC_COLOR` 등)를 전달했을 때의 구체적 처리 방식: `미확인`

[역주] 원문 마지막 문장에는 함수명이 `SetDestinationAlpha` 대신 `SetAlphaDestination`으로 오기되어 있습니다.

## 관련 함수

- `SetSourceAlpha`, `PsychAlphaBlending`
