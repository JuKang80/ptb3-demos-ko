# Screen('glScale')

- **원문 URL**: https://psychtoolbox.org/docs/Screen-glScale
- **확인 날짜**: 2026-12-26
- **번역 범위**: 공식 `Screen('glScale')` 문서 전체 요약·재구성 (호출 시그니처, `windowPtr`·`sx`·`sy`·`sz` 인자, 상위 기준 좌표계 대비 크기 변환 정의, OpenGL Red Book 1.0 Chapter 4 참고 안내). 단, 선택 인자 `sz` 기본값, `0` 또는 음수 배율 전달 시 동작, 행렬 누적 규칙·대상 행렬 모드, `windowPtr` 허용 대상 범위 및 반환값 유무는 원문 미기재(`미확인`).

## 개요

`Screen('glScale')`는 상위 기준 좌표계(enclosing reference frame)를 기준으로 공간상 `(sx, sy, sz)` 배율의 크기 변환(scale transform)을 정의하는 `Screen` 하위 명령입니다.

```matlab
Screen('glScale', windowPtr, sx, sy [, sz]);
```

## 인자

| 인자 | 구분 | 기본값 | 설명 |
|---|---|---|---|
| `windowPtr` | 필수 | — | 크기 변환을 적용할 대상 창 핸들 |
| `sx`, `sy` | 필수 | — | 상위 기준 좌표계 대비 공간상 X, Y축 크기 조절(scale) 배율 |
| `sz` | 선택 | `미확인` | 상위 기준 좌표계 대비 공간상 Z축 크기 조절(scale) 배율 |

## 동작 요약 및 참고

- **크기 변환 정의**: 현재 둘러싸고 있는 기준 좌표계(enclosing reference frame)를 기준으로 `(sx, sy, sz)` 배율의 공간상 크기 변환을 정의합니다.
- **추가 참고**: 자세한 내용은 OpenGL Red Book 1.0 Chapter 4 문서를 참고하도록 안내합니다.

- **[역주]** 원문에 다음과 같은 표기·렌더링 특이점이 있습니다:
  1. 본문 `"reference frame.See"`에서 마침표(`.`)와 다음 문장 `See` 사이에 공백이 빠져 있습니다.
  2. 참고 URL이 `http://www.opengl.org/documentation/red\_book\_1.0/\`처럼 밑줄 앞과 경로 끝에 이스케이프 역슬래시(`\`)가 그대로 들어간 깨진 링크로 렌더링되어 있습니다(의도된 대상은 OpenGL Red Book 1.0 Chapter 4).
  3. 문서 하단 `See also` 제목이 `###See also:`로 `###` 뒤 공백 없이 작성되어 공식 웹 페이지에서도 마크다운 제목으로 파싱되지 않으며 목록도 비어 있습니다.

## 원문 미확인 사항

- 선택 인자 `sz`를 생략했을 때의 기본값(원문 시그니처에 선택 인자 표시만 있고 기본 수치는 미기재): `미확인`
- `sx`, `sy`, `sz`에 `0` 또는 음수(축 반전/반사) 값을 전달했을 때의 동작: `미확인`
- 현재 행렬에 변환이 누적되는 순서(행렬 곱셈 방향) 및 적용 대상 OpenGL 행렬 모드: `미확인`
- `windowPtr`로 **온스크린 창** 외에 오프스크린 창이나 **텍스처** 핸들을 전달할 수 있는지 여부 및 반환값 유무: `미확인`

## 관련 함수

- 원문 `See also` 목록 비어 있음
  - **[역주]** 공식 페이지의 `###See also:` 섹션에 나열된 항목이 없습니다. 같은 행렬 변환 계열 하위 명령으로 `Screen('glPushMatrix')`, `Screen('glPopMatrix')`, `Screen('glLoadIdentity')`, `Screen('glTranslate')`, `Screen('glRotate')`가 있습니다.
