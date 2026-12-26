# Screen('glLoadIdentity')

- **원문 URL**: https://psychtoolbox.org/docs/Screen-glLoadIdentity
- **확인 날짜**: 2026-12-26
- **번역 범위**: 공식 `Screen('glLoadIdentity')` 문서 전체 요약·재구성 (호출 시그니처, OpenGL 행렬을 기본 단위 행렬로 초기화하는 동작, OpenGL Red Book 1.0 Chapter 4 참고 안내). 단, 초기화 대상 OpenGL 행렬 모드, 행렬 스택 보관 항목에 대한 영향, Psychtoolbox 기본 2D 좌표계와의 관계, `windowPtr` 허용 대상 범위 및 반환값 유무는 원문 미기재(`미확인`).

## 개요

`Screen('glLoadIdentity')`는 OpenGL 행렬을 기본 단위 행렬(default identity setting) 상태로 초기화하는 `Screen` 하위 명령입니다.

```matlab
Screen('glLoadIdentity', windowPtr);
```

## 인자

| 인자 | 구분 | 기본값 | 설명 |
|---|---|---|---|
| `windowPtr` | 필수 | — | OpenGL 행렬을 초기화할 대상 창 핸들 |

## 동작 요약 및 참고

- **단위 행렬 초기화**: 현재 OpenGL 행렬에 누적된 변환을 지우고 기본 단위 행렬(identity matrix) 설정으로 되돌립니다.
- **추가 참고**: 자세한 내용은 OpenGL Red Book 1.0 Chapter 4 문서를 참고하도록 안내합니다.

- **[역주]** 원문에 다음과 같은 표기·렌더링 특이점이 있습니다:
  1. 참고 URL이 `http://www.opengl.org/documentation/red\_book\_1.0/\`처럼 밑줄 앞과 경로 끝에 이스케이프 역슬래시(`\`)가 그대로 들어간 깨진 링크로 렌더링되어 있습니다(의도된 대상은 OpenGL Red Book 1.0 Chapter 4).
  2. 문서 하단 `See also` 제목이 `###See also:`로 `###` 뒤 공백 없이 작성되어 공식 웹 페이지에서도 마크다운 제목으로 파싱되지 않으며 목록도 비어 있습니다.

## 원문 미확인 사항

- 초기화되는 구체적인 OpenGL 행렬 대상(예: `GL_MODELVIEW` vs `GL_PROJECTION` 등) 및 행렬 스택에 백업된 항목에 대한 영향 여부: `미확인`
- 단위 행렬로 초기화했을 때 Psychtoolbox의 기본 2D 좌표 설정과의 관계: `미확인`
- `windowPtr`로 **온스크린 창** 외에 오프스크린 창이나 **텍스처** 핸들을 전달할 수 있는지 여부 및 반환값 유무: `미확인`

## 관련 함수

- 원문 `See also` 목록 비어 있음
  - **[역주]** 공식 페이지의 `###See also:` 섹션에 나열된 항목이 없습니다. 같은 행렬 변환 계열 하위 명령으로 `Screen('glPushMatrix')`, `Screen('glPopMatrix')`, `Screen('glTranslate')`, `Screen('glRotate')`, `Screen('glScale')`가 있습니다.
