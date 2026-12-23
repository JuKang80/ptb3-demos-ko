# Screen('TextBackgroundColor')

- **원문 URL**: https://psychtoolbox.org/docs/Screen-TextBackgroundColor
- **확인 날짜**: 2026-12-23
- **번역 범위**: 공식 `Screen('TextBackgroundColor')` 문서 전체 요약·재구성 (지정 창의 텍스트 배경색 조회·설정, 기본값 `[0,0,0,0]` 투명 검정, 배경 표시를 위한 비0 알파 및 `TextAlphaBlending` 설정 조건, 서브픽셀 안티앨리어싱 시 불투명 배경 요구사항). 단, `colorVector` 허용 형식(스칼라·3원소 RGB 등), 생략 시 반환값 상세 구조, 렌더러별 전체 지원 목록, `See also` 목록은 원문 미기재(`미확인`).

## 개요

`Screen('TextBackgroundColor')`는 지정한 창(`windowPtr`)에 텍스트를 그릴 때 사용하는 배경색(text background color)을 조회하거나 설정합니다.

```matlab
oldTextBackgroundColor=Screen('TextBackgroundColor', windowPtr [,colorVector]);
```

## 인자 및 반환값

| 항목 | 기본값 | 설명 |
|---|---|---|
| `windowPtr` | (필수) | 텍스트 배경색을 조회하거나 설정할 대상 창 핸들 |
| `colorVector` | `[0,0,0,0]` (창 초기 기본값; 호출 시 생략하면 조회) | 새로 지정할 텍스트 배경색 벡터 |
| `oldTextBackgroundColor` | — | 변경 이전(또는 현재) 텍스트 배경색 반환값 |

## 배경색 표시 조건 및 렌더러 주의사항

- **기본값은 완전 투명 검정(`[0,0,0,0]`)**: 초기 기본값이 `[0,0,0,0]`(완전 투명한 검정)이므로 기본 상태에서는 텍스트 배경이 화면에 보이지 않습니다.
- **비0 알파값 필수**: 텍스트 배경이 실제로 그려지려면 알파(alpha) 값을 최소한 `0`이 아닌 값으로 지정해야 합니다.
  - **[역주]** 원문에서 같은 문단 안에 `"alpha-value"`와 `"alpha value"`의 하이픈 표기가 혼용되어 있습니다.
- **일부 텍스트 렌더러의 알파 블렌딩 활성화 필요**: 원문 그대로 일부 텍스트 렌더러(예: `Apple OSX legacy text renderer 0`)에서는 텍스트 배경이 그려지도록 `Screen('Preference', 'TextAlphaBlending', 1);`을 호출해 사용자 제어 텍스트 알파 블렌딩을 함께 활성화해야 합니다.
  - **[역주]** 원문의 `"Apple OSX"`는 현행 공식 명칭 `macOS`의 구 표기(`OS X`의 공백 생략)입니다. 또한 `"legacy text renderer 0"`은 `Screen('Preference', 'TextRenderer', 0)`에 해당하는 구형 렌더러 번호 `0`을 가리키지만, 원문에는 `TextRenderer` 설정명이 명시되지 않았습니다.
- **서브픽셀 안티앨리어싱(sub-pixel anti-aliasing) 조건**: 텍스트를 서브픽셀 안티앨리어싱으로 그리려는 경우, 일부 렌더러에서는 선택한 색상 모드의 최대 알파값(예: `255`)을 갖는 **불투명(opaque)** 텍스트 배경색을 설정해야 합니다.

## 원문 미확인 사항

- `colorVector`에 스칼라 회색조나 3원소 `[R G B]` 벡터를 전달했을 때의 알파 기본 처리 여부 및 부동소수점(`0~1`) 색상 모드 등에서의 세부 동작(원문은 `[0,0,0,0]`과 불투명 알파 예시 `255`만 기재): `미확인`
- `colorVector`를 생략해 조회 전용으로 호출할 때 `oldTextBackgroundColor`의 벡터 형식(항상 4원소인지 여부 등): `미확인`
- `TextAlphaBlending = 1` 또는 불투명 배경색이 필요한 OS별·백엔드별 텍스트 렌더러 전체 목록: `미확인`
- 공식 문서 `See also` 관련 함수 목록(원문 공란): `미확인`

## 관련 함수

- `미확인` (공식 원문 `See also` 항목 공란; 본문에 `Screen('Preference', 'TextAlphaBlending', 1)` 언급)
