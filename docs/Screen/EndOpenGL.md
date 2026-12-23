# Screen('EndOpenGL')

- **원문 URL**: https://psychtoolbox.org/docs/Screen-EndOpenGL
- **확인 날짜**: 2026-12-24
- **번역 범위**: 공식 `Screen('EndOpenGL')` 문서 전체 요약·재구성 (외부 OpenGL 렌더링 종료 및 2D 그리기 복귀, 호출 누락 시 스크립트 중단 규칙). 단, `BeginOpenGL` 미호출 상태나 다른 창 핸들 전달 시의 동작 및 세부 상태 복원 항목은 원문 미기재(`미확인`).

## 개요

`Screen('EndOpenGL')`은 외부 OpenGL 코드에 의한 렌더링을 종료하고, `windowPtr` 창이 다시 Psychtoolbox의 2D 그리기 명령을 받을 수 있도록 준비합니다. `Screen('BeginOpenGL')`과 짝을 이루는 함수입니다.

```matlab
Screen('EndOpenGL', windowPtr);
```

## 호출 의무 및 주의사항

- `windowPtr`은 외부 OpenGL 렌더링을 종료할 대상 창 핸들입니다.
- 원문 그대로 `Screen('BeginOpenGL')`을 사용해 MATLAB에서 외부 OpenGL 그리기를 활성화했다면(`Whenever you used Screen('BeginOpenGL') to enable external OpenGL drawing from Matlab`), 다음 중 하나에 해당할 때 반드시(`*must*`) `Screen('EndOpenGL')`을 호출해야 합니다.
  1. 현재 창에서의 외부 OpenGL 작업을 마치고 **다른 창에 그리려는 경우**
  2. 다시 **`Screen` 명령을 사용하려는 경우**
- **[역주]** 원문에서 강조용 별표 `*must*`가 서식 변환 없이 평문 그대로 노출되어 있으며, 공식 표기 `MATLAB`을 `"Matlab"`으로, 일반 조건절의 동사를 과거형 `"Whenever you used"`(`Whenever you use`가 더 자연스러움)로 표기했습니다.
- 이 호출을 생략하면 **Psychtoolbox가 스크립트 실행을 중단(abort)**합니다.

## 원문 미확인 사항

- `Screen('BeginOpenGL')`을 먼저 호출하지 않은 상태에서 `Screen('EndOpenGL')`을 호출했을 때의 동작(무시 vs 오류): `미확인`
- `Screen('BeginOpenGL')`에 넘긴 것과 다른 `windowPtr`를 전달했을 때의 동작: `미확인`
- `Screen('EndOpenGL')` 호출 시 수행되는 내부 OpenGL 상태 복원·동기화 항목 전체(`Screen('BeginOpenGL')` 문서에 언급된 프레임버퍼 바인딩 `0` 초기화 외 추가 항목): `미확인`

## 관련 함수

- `BeginOpenGL`, `SetOpenGLTexture`, `GetOpenGLTexture`, `moglcore`
