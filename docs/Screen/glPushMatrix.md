# Screen('glPushMatrix')

- **원문 URL**: https://psychtoolbox.org/docs/Screen-glPushMatrix
- **확인 날짜**: 2026-12-26
- **번역 범위**: 공식 `Screen('glPushMatrix')` 문서 전체 요약·재구성 (호출 시그니처, 현재 활성 OpenGL 행렬의 스택 백업 동작, 스택 용량 제한 `27`개 슬롯, `glPopMatrix` 짝 호출 필요성, OpenGL Red Book 1.0 Chapter 4 참고 안내). 단, 기본 적용 대상 OpenGL 행렬 모드, `windowPtr` 허용 대상 범위, 스택 오버플로 시 오류 처리 방식 및 반환값 유무는 원문 미기재(`미확인`).

## 개요

`Screen('glPushMatrix')`는 현재 활성화된 OpenGL 행렬의 백업 복사본을 나중에 다시 사용할 수 있도록 행렬 스택(matrix stack)에 저장하는 `Screen` 하위 명령입니다. 행렬 변환을 일시적으로 적용하기 전에 현재 상태를 보존할 때 사용합니다.

```matlab
Screen('glPushMatrix', windowPtr);
```

## 인자

| 인자 | 구분 | 기본값 | 설명 |
|---|---|---|---|
| `windowPtr` | 필수 | — | OpenGL 행렬 스택을 조작할 대상 창 핸들 |

## 동작 요약 및 유의사항

- **행렬 백업 저장**: 현재 활성화된 OpenGL 행렬(원문 표현: `"active current OpenGL matrix"`)의 복사본을 행렬 스택에 푸시(push)해 보관합니다.
- **스택 용량 제한**: 행렬 백업 스택의 용량은 제한되어 있으며, 일반적으로 **`27`개 슬롯**을 넘지 않습니다.
- **`glPopMatrix`와의 짝 호출 필수**: 스택 오버플로를 방지하려면 `Screen('glPushMatrix')`를 호출할 때마다 적절한 위치에서 대응하는 `Screen('glPopMatrix')`를 호출해야 합니다.
- **추가 참고**: 자세한 원리는 OpenGL Red Book 1.0 Chapter 4 문서를 참고하도록 안내합니다.

- **[역주]** 원문에 다음과 같은 표기·렌더링 특이점이 있습니다:
  1. `"Store a backup copy of active current OpenGL matrix"`에서 `active`와 `current`가 중복 수식으로 쓰였고 정관사 `the`가 생략되어 있습니다.
  2. 참고 URL이 `http://www.opengl.org/documentation/red\_book\_1.0/\`처럼 밑줄 앞과 경로 끝에 이스케이프 역슬래시(`\`)가 그대로 들어간 깨진 링크로 렌더링되어 있습니다(의도된 대상은 OpenGL Red Book 1.0 Chapter 4).
  3. 문서 하단 `See also` 제목이 `###See also:`로 `###` 뒤 공백 없이 작성되어 공식 웹 페이지에서도 마크다운 제목으로 파싱되지 않으며 목록도 비어 있습니다.

## 원문 미확인 사항

- 어떤 OpenGL 행렬 스택(예: `GL_MODELVIEW`, `GL_PROJECTION`, `GL_TEXTURE` 중 어느 행렬)이 기본 활성 대상인지: `미확인`
- `windowPtr`로 **온스크린 창** 외에 오프스크린 창이나 **텍스처** 핸들을 전달할 수 있는지 여부: `미확인`
- 스택 용량(`27`개 슬롯 초과) 오버플로 발생 시 구체적인 오류 처리 방식(예외 중단 vs OpenGL 오류 플래그만 설정): `미확인`
- 반환값 유무(원문 시그니처에 반환값 미기재): `미확인`

## 관련 함수

- 원문 `See also` 목록 비어 있음
  - **[역주]** 공식 페이지의 `###See also:` 섹션에 나열된 항목이 없습니다. 본문에서 직접 언급된 관련 명령은 `Screen('glPopMatrix')`이며, 같은 행렬 변환 계열 하위 명령으로 `Screen('glLoadIdentity')`, `Screen('glTranslate')`, `Screen('glRotate')`, `Screen('glScale')`가 있습니다.
