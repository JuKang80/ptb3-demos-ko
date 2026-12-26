# Screen('glRotate')

- **원문 URL**: https://psychtoolbox.org/docs/Screen-glRotate
- **확인 날짜**: 2026-12-26
- **번역 범위**: 공식 `Screen('glRotate')` 문서 전체 요약·재구성 (호출 시그니처, `windowPtr`·`angle`·`rx`·`ry`·`rz` 인자와 기본값 `0`/`0`/`1`, 각도 단위 `degrees`, 상위 기준 좌표계 대비 회전 변환 정의, OpenGL Red Book 1.0 Chapter 4 참고 안내). 단, 양의 각도 회전 방향, 영벡터·비정규화 회전축 처리, 행렬 누적 규칙·대상 행렬 모드, `windowPtr` 허용 대상 범위 및 반환값 유무는 원문 미기재(`미확인`).

## 개요

`Screen('glRotate')`는 상위 기준 좌표계(enclosing reference frame)를 기준으로 공간상 벡터 `(rx, ry, rz)`가 정의하는 회전축 둘레로 `angle`도(`degrees`)만큼 회전하는 변환을 정의하는 `Screen` 하위 명령입니다.

```matlab
Screen('glRotate', windowPtr, angle, [rx = 0], [ry = 0] ,[rz = 1]);
```

- **[역주]** 원문 시그니처에서 `[ry = 0] ,[rz = 1]`의 쉼표(`,`)가 앞 공백 뒤에 붙고 뒤 공백이 빠져 있으며, 일반적인 선택 인자 표기(`[, rx = 0]`)와 달리 쉼표가 대괄호 바깥에 놓여 있습니다.

## 인자

| 인자 | 구분 | 기본값 | 설명 |
|---|---|---|---|
| `windowPtr` | 필수 | — | 회전 변환을 적용할 대상 창 핸들 |
| `angle` | 필수 | — | 회전 각도(단위: 도, `degrees`) |
| `rx` | 선택 | `0` | 회전축 벡터 `(rx, ry, rz)`의 X 성분 |
| `ry` | 선택 | `0` | 회전축 벡터 `(rx, ry, rz)`의 Y 성분 |
| `rz` | 선택 | `1` | 회전축 벡터 `(rx, ry, rz)`의 Z 성분 |

## 동작 요약 및 참고

- **축 기반 회전 정의**: 상위 기준 좌표계(enclosing reference frame)를 기준으로 벡터 `(rx, ry, rz)`가 지정하는 축을 중심으로 `angle`도(`degrees`) 회전 변환을 정의합니다. 기본 축은 `(0, 0, 1)`(Z축)입니다.
- **추가 참고**: 자세한 내용은 OpenGL Red Book 1.0 Chapter 4 문서를 참고하도록 안내합니다.

- **[역주]** 원문 본문·하단에 다음과 같은 표기·렌더링 특이점이 있습니다:
  1. 본문 `"reference frame.See"`에서 마침표(`.`)와 다음 문장 `See` 사이에 공백이 빠져 있고, `(rx,ry,rz)`에는 쉼표 뒤 공백이 생략되어 있습니다.
  2. 참고 URL이 `http://www.opengl.org/documentation/red\_book\_1.0/\`처럼 밑줄 앞과 경로 끝에 이스케이프 역슬래시(`\`)가 그대로 들어간 깨진 링크로 렌더링되어 있습니다(의도된 대상은 OpenGL Red Book 1.0 Chapter 4).
  3. 문서 하단 `See also` 제목이 `###See also:`로 `###` 뒤 공백 없이 작성되어 공식 웹 페이지에서도 마크다운 제목으로 파싱되지 않으며 목록도 비어 있습니다.

## 원문 미확인 사항

- 양의 `angle` 값에 대한 회전 방향(시계 방향 vs 반시계 방향, 2D 화면 좌표계 기준): `미확인`
- 회전축 벡터 `(rx, ry, rz)`에 `(0, 0, 0)` 영벡터 또는 비정규화 벡터를 전달했을 때의 처리 방식: `미확인`
- 현재 행렬에 변환이 누적되는 순서(행렬 곱셈 방향) 및 적용 대상 OpenGL 행렬 모드: `미확인`
- `windowPtr`로 **온스크린 창** 외에 오프스크린 창이나 **텍스처** 핸들을 전달할 수 있는지 여부 및 반환값 유무: `미확인`

## 관련 함수

- 원문 `See also` 목록 비어 있음
  - **[역주]** 공식 페이지의 `###See also:` 섹션에 나열된 항목이 없습니다. 같은 행렬 변환 계열 하위 명령으로 `Screen('glPushMatrix')`, `Screen('glPopMatrix')`, `Screen('glLoadIdentity')`, `Screen('glTranslate')`, `Screen('glScale')`가 있습니다.
