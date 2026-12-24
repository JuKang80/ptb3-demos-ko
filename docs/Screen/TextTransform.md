# Screen('TextTransform')

- **원문 URL**: https://psychtoolbox.org/docs/Screen-TextTransform
- **확인 날짜**: 2026-12-24
- **번역 범위**: 공식 `Screen('TextTransform')` 문서 전체 요약·재구성 (텍스트 그리기에 적용할 2×3 2D 아핀 변환 행렬 조회·설정, 항등 변환 기본값, 렌더러별 지원 현황 및 2016년 2월 기준 FTGL vs Apple CoreText 차이, `TextBounds`·위치 정밀도 저하 주의 및 이미지 처리 파이프라인 대안 권장). 단, 항등 행렬의 수치 표기·초기화 인자, 2016년 2월 이후 렌더러 지원 변화, 변환 원점·이동 성분 단위 및 잘못된 행렬 입력 오류 처리는 원문 미기재(`미확인`).

## 개요

`Screen('TextTransform')`은 지정한 창(`windowPtr`)에서 그려지는 텍스트에 적용할 2D 아핀 변환(affine transformation) 행렬을 조회하거나 설정합니다.

```matlab
oldMatrix = Screen('TextTransform', windowPtr [, newMatrix]);
```

## 인자, 반환값 및 행렬 구조

| 인자 / 반환값 | 기본값 | 설명 |
|---|---|---|
| `windowPtr` | (필수) | 아핀 변환을 설정하거나 조회할 대상 창 핸들 |
| `newMatrix` | 생략 시 조회 전용 | 새로 지정할 `2×3` 아핀 변환 행렬 |
| `oldMatrix` | — | 현재 지정되어 있는 `2×3` 아핀 변환 행렬 |

- **2×3 행렬 구성**: 처음 2개 열은 `2×2` 선형 변환 행렬을, 3번째 열은 `tx`, `ty` 평행이동(translation) 성분을 인코딩합니다.
  ```text
  [ xx, xy, tx ]
  [ yx, yy, ty ]
  ```
- **기본값**: 아핀 변환 행렬의 기본값은 항등 변환 행렬(identity transformation matrix)이며, 별도 설정이 없으면 창에 어떠한 아핀 변환도 적용되지 않습니다.

## 텍스트 렌더러 지원 현황 및 한계

- **렌더러별 지원 여부**: 원문 그대로 모든 텍스트 렌더러가 아핀 변환 적용을 지원하는 것은 아닙니다(`"Not all text renderers do support application of affine transformations to text."`). 변환을 지원하지 않는 렌더러에서는 설정한 아핀 변환이 텍스트를 그릴 때 경고 없이 조용히 무시됩니다(`silently ignored`).
  - **[역주]** 원문 `"Not all text renderers do support"`에서 조동사 `do`는 불필요한 강조 표현이며 표준 영어에서는 `"Not all text renderers support"`가 자연스럽습니다. 또한 바로 위 행렬 설명 문장 `"The first 2 columns encode the 2x2 matrix, the 3rd column encodes tx, ty translation:"`에는 두 절을 쉼표로만 이은 쉼표 접합(comma splice)이 있습니다.
- **2016년 2월 기준 지원 현황**:
  - **표준 FTGL 텍스트 렌더러**: 의미 있는 수준으로 아핀 변환을 지원하는 유일한 렌더러입니다.
  - **구형 Apple OSX `CoreText` 렌더러**: 다소 불완전하고 제한적인 방식으로만 변환을 지원하며, 성능이 크게 저하됩니다.
- **바운딩 박스 및 배치 정밀도 저하**: 항등 행렬이 아닌 아핀 변환을 적용하면 `Screen('TextBounds')`가 반환하는 텍스트 바운딩 박스(bounding box)의 정밀도와 텍스트 배치(positioning) 정확도가 떨어질 수 있습니다. 또한 원문 그대로 텍스트 위치와 바운딩 박스 측면에서(`"wrt. text positioning and bounding boxes"`) 텍스트 렌더러마다 결과가 일관되지 않을 수 있습니다.
  - **[역주]** 원문의 `"wrt."`는 `"with respect to"`(~에 관하여)의 축약 표기입니다.

## 권장 대안

- 대부분의 경우 텍스트에만 개별 아핀 변환을 거는 것보다, **Psychtoolbox 이미지 처리 파이프라인(image processing pipeline)의 범용 기하학적 자극 후처리(geometric stimulus post-processing)**를 사용하는 편이 낫습니다.
- 이 방식을 사용하면 이해하기 쉬운 좌표계 안에서 정확한 텍스트 배치와 바운딩 박스를 유지한 채, 후처리 단계에서 텍스트와 다른 시각 자극 콘텐츠 모두에 일관된 기하학적 변환을 적용할 수 있습니다.

## 원문 미확인 사항

- 항등 변환 행렬의 명시적 수치 표기(수학적 관례상 `[1, 0, 0; 0, 1, 0]`이나 원문에는 성분 값 미기재) 및 `newMatrix`에 `[]`를 전달해 기본값으로 되돌릴 수 있는지 여부: `미확인`
- 2016년 2월 이후 버전의 Psychtoolbox에서 추가·변경된 텍스트 렌더러의 아핀 변환 지원 현황: `미확인`
- 변환 적용 시 좌표 원점 기준(창 원점 vs 텍스트 그리기 시작점)과 이동 성분 `tx`, `ty`의 단위(픽셀 여부) 및 축 방향: `미확인`
- `2×3`이 아닌 크기의 행렬이나 특이 행렬(singular matrix)을 `newMatrix`로 전달했을 때의 오류 처리 동작: `미확인`

## 관련 함수

- `TextBounds`, `TextSize`, `TextFont`, `TextStyle`, `TextColor`, `TextBackgroundColor`, `Preference`
  - **[역주]** 공식 원문 `See also` 목록은 쉼표 없이 공백으로 나열되어 있으며, 앞의 6개 `Screen` 하위 명령은 링크가 걸려 있는 반면 마지막 `Preference`는 링크 없는 일반 텍스트로 표기되어 있습니다.
