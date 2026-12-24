# Screen('GetOpenGLTexture')

- **원문 URL**: https://psychtoolbox.org/docs/Screen-GetOpenGLTexture
- **확인 날짜**: 2026-12-24
- **번역 범위**: 공식 `Screen('GetOpenGLTexture')` 문서 전체 요약·재구성 (PTB **텍스처**에 대응하는 OpenGL **텍스처** ID·타깃·좌표 매핑 조회, 호출 직후 OpenGL 렌더링 컨텍스트 자동 활성화, 기본 OpenGL 바인딩 사용 예). 단, `(x, y)` 생략 시 `texcoord_u`·`texcoord_v` 반환값, 벡터 좌표 입력 지원 여부, 오프스크린 창 핸들 지원 여부 및 컨텍스트 복원 규칙은 원문 미기재(`미확인`).

## 개요

`Screen('GetOpenGLTexture')`는 Psychtoolbox **텍스처**(`textureHandle`)에 대응하는 OpenGL **텍스처** 정보를 조회해 반환합니다. 원문 그대로 `windowPtr`는 **텍스처**를 반환할 대상 **온스크린 창** 핸들(`"“windowPtr” is the handle of the onscreen window for which texture should be returned."`)이며, 선택적으로 PTB **텍스처** 좌표 `(x, y)`를 전달하면 대응하는 OpenGL **텍스처** 좌표 `(texcoord_u, texcoord_v)`로 매핑해 줍니다.

```matlab
[ gltexid gltextarget texcoord_u texcoord_v ] =Screen('GetOpenGLTexture', windowPtr, textureHandle [, x][, y]);
```

- **[역주]** 원문에 다음과 같은 표기·문법 오류가 있습니다: (1) 시그니처 끝부분 `[, x][, y]` 사이에 공백이 빠져 있고 `=Screen(` 사이 공백도 생략되어 있습니다. (2) `"for which texture should be returned"`에 정관사가 누락되었습니다(`for which the texture`). (3) 다른 인자·반환값(`'textureHandle'`, `'gltexid'` 등)은 작은따옴표를 쓴 반면 `"windowPtr"`만 큰따옴표로 표기되어 일관성이 떨어집니다.

## 인자 및 반환값

### 인자
| 인자 | 기본값 | 설명 |
|---|---|---|
| `windowPtr` | (필수) | **텍스처**를 조회할 대상 **온스크린 창** 핸들 |
| `textureHandle` | (필수) | 정보를 요청할 Psychtoolbox **텍스처** 핸들 |
| `x`, `y` | `미확인` (선택) | OpenGL **텍스처** 좌표로 변환할 Psychtoolbox **텍스처** 좌표 |

### 반환값
| 반환값 | 설명 |
|---|---|
| `gltexid` | 해당 **텍스처**를 바인딩할 때 사용하는 OpenGL **텍스처** ID |
| `gltextarget` | 사용할 OpenGL **텍스처** 타깃(target) 유형 |
| `texcoord_u`, `texcoord_v` | 입력한 PTB **텍스처** 좌표 `x`, `y`에 대응하는 OpenGL **텍스처** 좌표 |

## OpenGL 컨텍스트 활성화 및 사용 예

- **컨텍스트 자동 활성화**: 이 함수를 호출한 직후에는 요청한 **텍스처**에 맞는 OpenGL 렌더링 컨텍스트가 즉시 사용할 수 있도록 활성화된 상태가 됩니다.
- **원문 사용 예**: 원문에서는 다음과 같이 OpenGL 바인딩과 정점 좌표 할당 예시를 제시합니다(`"glBindTexture(gltextarget, gltexid); // Activate and bind req. texture. glTexCoord2d(texcoord_u, texcoord_v); // Assign texture pixel (x,y) to next vertex."`).
  - `glBindTexture(gltextarget, gltexid)`: 요청한 **텍스처**를 활성화하고 바인딩합니다.
  - `glTexCoord2d(texcoord_u, texcoord_v)`: 다음 정점(vertex)에 **텍스처** 픽셀 `(x, y)`를 할당합니다.
  - 세부 OpenGL 사용법은 OpenGL 참고 서적을 참조하도록 안내합니다.
  - **[역주]** 원문 예시 코드에 MATLAB 주석 기호(`%`)가 아닌 C/C++ 스타일 주석(`//`)과 축약어 `"req. texture"`(`requested texture`)가 사용되었습니다. MATLAB에서 MOGL로 실행할 때는 `%` 주석으로 바꿔야 합니다.

## 원문 미확인 사항

- 선택 인자 `x`, `y`를 생략하거나 `x`만 단독으로 전달했을 때 `texcoord_u`, `texcoord_v`의 반환값: `미확인`
- `x`, `y`에 스칼라가 아닌 배열(벡터/행렬) 좌표를 전달해 일괄 변환할 수 있는지 여부 및 좌표 범위 초과 시 동작: `미확인`
- `textureHandle`에 일반 **텍스처** 외에 오프스크린 창 핸들을 전달할 수 있는지 여부: `미확인`
- 호출 직후 활성화된 OpenGL 렌더링 컨텍스트를 일반 `Screen` 그리기 명령으로 돌아가기 전에 별도 함수(예: `Screen('EndOpenGL')`)로 복원해야 하는지 여부: `미확인`

## 관련 함수

- `SetOpenGLTexture`
