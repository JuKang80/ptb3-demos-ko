# SetSourceAlpha

- **원문 URL**: https://psychtoolbox.org/docs/SetSourceAlpha
- **확인 날짜**: 2026-12-26
- **번역 범위**: 공식 원문 기반 한국어 설명·요약 (원문 시그니처 표기, `sourceFactorStr`에 맞춘 알파 값 삽입 동작, `SetDestinationAlpha`와 알파 저장 평면 공유 시 덮어쓰기 주의사항, OpenGL 알파 블렌딩 정밀도 테스트 용도, `see also`, 공식 소스 경로). 단, 원문에서 잘린 시그니처의 나머지 인자 목록과 `alpha` 허용 형태·범위는 원문 미기재(`미확인`).

## 개요

`SetSourceAlpha`는 지정한 OpenGL 소스 블렌딩 팩터(`sourceFactorStr`)로 알파 블렌딩을 수행할 때 원하는 `alpha` 값이 적용되도록, 소스 이미지 또는 대상 이미지의 적절한 위치에 `alpha`를 삽입하는 함수입니다. (공식 경로: `Psychtoolbox/PsychAlphaBlending/SetSourceAlpha.m`)

- 공식 문서 상단의 호출 구문은 다음과 같이 끝부분이 잘린 상태로 기재되어 있습니다(`SetDestinationAlpha`와 대칭 구조로 보이나, 단독 페이지 기준 뒷부분 인자명은 `미확인`).

```matlab
% 원문 그대로의 미완성 시그니처 표기:
[newSourceMat, newDestinationMat] = SetSourceAlpha(SourceFactorStr
```

- 주로 OpenGL 알파 블렌딩 정밀도를 테스트하는 용도로 활용됩니다.

## `SetDestinationAlpha`와의 상호작용 주의사항

- 소스 팩터 문자열과 대상 팩터 문자열의 일부 조합에서는 `SetSourceAlpha`가 뒤이어 호출한 `SetDestinationAlpha` 결과를 무효화하거나, 이전 `SetDestinationAlpha` 설정을 덮어쓸 수 있습니다.
- 두 팩터가 서로 다른 알파 값을 필요로 하면서도 **동일한 이미지 평면(저장 위치)**을 공유할 때 이런 충돌이 발생합니다.
- 예를 들어 소스 알파와 대상 알파 모두 소스 표면의 알파 평면(`GL_SRC_ALPHA`)을 참조한다면, 소스 알파를 `0`으로 설정할 때 대상 알파 역시 `0`으로 바뀌게 됩니다.

## 원문 미확인 사항

- 잘린 시그니처 뒷부분의 정확한 인자 순서·이름(`alpha`, `sourceImage`, `destinationImage` 등): `미확인`
- `alpha`의 허용 형태(스칼라/2D 행렬) 및 값 범위(0–255 vs 0–1), 상수·색상 블렌딩 팩터 전달 시의 동작: `미확인`

[역주] 원문 문서에는 `SetDestinationAlpha` 문서를 복사·수정하는 과정에서 남은 것으로 보이는 오기가 여러 곳에 있습니다. (1) 첫 줄 시그니처 `[newSourceMat, newDestinationMat]=SetSourceAlpha(SourceFactorStr`가 인자 목록과 닫는 괄호 없이 잘려 있고 `SourceFactorStr` 대소문자가 본문 `sourceFactorStr`와 다릅니다. (2) 첫 문단 끝에서 `"selected as the destination alpha"`라고 대상 알파로 오기되어 있습니다. (3) 마지막 문장에서도 함수명이 `SetSourceAlpha` 대신 `SetAlphaDestination`으로 오기되어 있습니다.

## 관련 함수

- `SetDestinationAlpha`, `PsychAlphaBlending`
