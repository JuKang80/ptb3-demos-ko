# Screen('TextColor')

- **원문 URL**: https://psychtoolbox.org/docs/Screen-TextColor
- **확인 날짜**: 2026-12-23
- **번역 범위**: 공식 `Screen('TextColor')` 문서 전체 요약·재구성 (지정 창의 텍스트 색상 조회·설정). 단, `colorVector` 허용 형식과 수치 범위, 초기 기본 색상, `colorVector` 생략 시 반환 세부 형식, `Screen('DrawText')`의 `color` 인자와의 관계, `See also` 항목은 원문 미기재(`미확인`).

## 개요

`Screen('TextColor')`는 지정한 창 `windowPtr`의 텍스트 색상을 조회하거나 설정합니다.

```matlab
oldTextColor=Screen('TextColor', windowPtr [,colorVector]);
```

- 원문 그대로: `Read/Set the text color for the specified window`
- **[역주]** 원문 설명 문장 끝에 마침표(`.`)가 생략되어 있습니다.

## 인자 및 반환값

| 인자 / 반환값 | 기본값 | 설명 |
|---|---|---|
| `windowPtr` | (필수) | 텍스트 색상을 조회하거나 설정할 대상 창 핸들 |
| `colorVector` | 생략 시 조회 전용 | 새로 설정할 텍스트 색상 벡터 |
| `oldTextColor` | — | 이전(또는 현재) 텍스트 색상 반환값 |

## 원문 미확인 사항

- `colorVector`의 허용 형식(스칼라 CLUT 인덱스, `[r g b]` 3원소, `[r g b a]` 4원소 지원 여부) 및 값 범위(`0~255` vs `0~1`): `미확인`
- 새 창을 열었을 때의 초기 기본 텍스트 색상 값: `미확인`
- `colorVector`를 생략하고 호출할 때 `oldTextColor`의 반환 원소 개수 및 자료형: `미확인`
- `Screen('DrawText')` 호출 시 전달하는 `color` 인자가 `Screen('TextColor')`로 설정된 창 상태를 덮어쓰는지 여부: `미확인`
- 공식 문서 `See also` 관련 함수 목록(원문 공란): `미확인`

## 관련 함수

- `미확인` (공식 원문 `See also` 항목 공란)
