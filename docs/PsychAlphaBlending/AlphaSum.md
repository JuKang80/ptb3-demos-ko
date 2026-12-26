# AlphaSum

- **원문 URL**: https://psychtoolbox.org/docs/AlphaSum
- **확인 날짜**: 2026-12-26
- **번역 범위**: 공식 원문 기반 한국어 설명·요약 (호출 문법, `Screen` 방식의 알파 블렌딩 항 합산 및 클램핑 역할, `see also`, 공식 소스 경로). 단, 구체적인 클램핑 상한/하한 값, 허용 자료형 및 차원 제약은 원문 미기재(`미확인`).

## 개요

`AlphaSum`은 알파 블렌딩으로 결합되는 두 이미지 항(`image1`, `image2`)의 합을 `Screen`의 동작 방식에 맞게 계산해 반환하는 함수입니다. (공식 경로: `Psychtoolbox/PsychAlphaBlending/AlphaSum.m`)

```matlab
sumImage = AlphaSum(image1, image2)
```

- 공식 `PsychAlphaBlending` 색인 페이지(`https://psychtoolbox.org/docs/PsychAlphaBlending`) 설명에 따르면, 대상(destination) 알파 항과 소스(source) 알파 항을 더한 뒤 허용 범위로 클램핑(clamp)합니다.

## 입력 인자 및 반환값

| 구분 | 이름 | 필수 여부 | 설명 |
|---|---|---|---|
| 입력 | `image1` | 필수 | 알파 팩터가 적용된 첫 번째 이미지 행렬 |
| 입력 | `image2` | 필수 | 알파 팩터가 적용된 두 번째 이미지 행렬 |
| 출력 | `sumImage` | - | `Screen` 알파 블렌딩 규칙에 따라 두 이미지를 합산·클램핑한 결과 행렬 |

## 원문 미확인 사항

- 클램핑 범위(예: `[0, 255]` vs `[0, 1]`), 반올림 여부, 입력 행렬의 자료형·채널 수 제약: `미확인`

[역주] 원문 `see also`에는 `AlphaSourceProduct`, `AlphaDestinationProduct`라고 표기되어 있으나, 실제 `PsychAlphaBlending` 폴더에 존재하는 대응 함수명은 `AlphaSourceTerm`, `AlphaDestinationTerm`입니다.

## 관련 함수

- `AlphaSourceTerm`, `AlphaDestinationTerm`, `PsychAlphaBlending`
