# Screen('BlendFunction')

- **원문 URL**: https://psychtoolbox.org/docs/Screen-BlendFunction
- **확인 날짜**: 2026-12-22
- **번역 범위**: 공식 `Screen('BlendFunction')` 문서 전체 요약·재구성 (알파 블렌딩 원리, 기본값 및 대표 블렌딩 인자, 색상 쓰기 마스크 `colorMaskNew`, 창별 독립 설정 범위). 단, `PsychAlphaBlending`이 제공하는 전체 블렌딩 상수 목록과 일부 인자만 생략해 호출할 때의 규칙은 원문 미기재(`미확인`).

## 개요

`Screen('BlendFunction')`은 지정한 창 `windowIndex`의 현재 알파 블렌딩(alpha-blending) 모드와 색상 버퍼 쓰기 마스크(color buffer writemask)를 조회하거나 새로 설정합니다. 이전 설정값은 `sourceFactorOld`, `destinationFactorOld`, `colorMaskOld`로 반환됩니다.

```matlab
[sourceFactorOld, destinationFactorOld, colorMaskOld]=Screen('BlendFunction', windowIndex, [sourceFactorNew], [destinationFactorNew], [colorMaskNew]);
```

## 알파 블렌딩 원리 및 기본값

- 알파 블렌딩은 창에 이미 저장된 픽셀 색상인 **대상 색상(destination color)** `[Rd Gd Bd Ad]`와 새 그리기 명령의 **원본 색상(source color)** `[Rs Gs Bs As]`를 조합해 새 픽셀 색상 `[Rn Gn Bn An]`을 만드는 기능입니다.
  ```text
  [Rn Gn Bn An] = blendequation([Rs Gs Bs As], [Rd Gd Bd Ad])
  ```
- **기본값 (비활성)**: `sourceFactorNew = GL_ONE`, `destinationFactorNew = GL_ZERO`. 블렌딩이 꺼져 있으므로 픽셀 `(x, y)` 위에 새로 그리면 기존 색상을 완전히 덮어씁니다(`I(x,y) = [Rs Gs Bs As]`).
- 선택 가능한 블렌딩 인자 목록과 세부 수식은 `help PsychAlphaBlending` 및 해당 폴더 내 함수 도움말을 참고합니다.

## 가장 흔히 쓰는 알파 블렌딩 설정

- 원문 그대로: 가장 보편적인 조합은 `sourceFactorNew = GL_SRC_ALPHA`, `destinationFactorNew = GL_ONE_MINUS_SRC_ALPHA`이며(`"GL_ONE_MINUS_SRC_ALPHA They are needed"`), 다음 작업에 필수적입니다.
  - `Screen('DrawLines')`, `Screen('DrawDots')`의 올바른 안티앨리어싱(smoothing)
  - `Screen('DrawTexture')`로 마스크가 적용된 자극 그리기
  - **[역주]** 원문에 `"GL_ONE_MINUS_SRC_ALPHA They are needed"`로 문장 끝 마침표(`.`)가 빠져 있습니다.
- 활용 예시 데모: `DotDemo`, `LinesDemo`, `AlphaImageDemo`, `GazeContingentDemo`

## 색상 쓰기 마스크 (`colorMaskNew`)

특정 색상 채널에 대한 쓰기를 비활성화해, 그리기 명령이 일부 채널에만 반영되도록 제한할 수 있습니다.

- 원문 그대로: 예를 들어 파랑·초록·알파 채널은 유지한 채 빨강 채널(`red chahnnel`)만 변경할 수 있습니다.
  - **[역주]** 원문에 `"chahnnel"`(`channel`의 오타)이 있습니다.
- **`colorMaskNew` 형식 (4원소 벡터 `[R G B A]`)**:
  - 각 원소 순서: 1번째 = 빨강(R), 2번째 = 초록(G), 3번째 = 파랑(B), 4번째 = 알파(A)
  - 원문 그대로: 각 값이 **`0`보다 크면 쓰기 허용**, **`0`이면 쓰기 차단**됩니다(`"writing to the red color channel are allowed"`, `"green channels state"`, `"blue channels state"`, `"alpha channels state"`).
  - **[역주]** 원문에 단수 주어 `writing`에 복수 동사 `are`가 쓰였고(`is allowed`), `"green/blue/alpha channels state"`에서 소유격 아포스트로피(`channel's state`)가 누락되었습니다.
- **기본값**: 모든 채널 허용(`'all enabled'`), 즉 원문 표기 `ie. [1 1 1 1]`.
  - **[역주]** 원문에 `"ie."`로 표기되어 있으나 표준 약어 표기는 `"i.e."`입니다.
- **설정 예시**:
  - `[1 1 0 0]`: 빨강·초록 채널만 갱신 허용, 파랑·알파 채널 차단
  - `[0 1 0 1]`: 초록·알파 채널만 갱신 허용, 빨강·파랑 채널 차단

## 적용 범위

- 알파 블렌딩과 색상 쓰기 마스크 설정은 **창 단위(per window)**로 유지됩니다.
- 따라서 각 **온스크린 창**, 오프스크린 창, 또는 **텍스처**마다 서로 다른 블렌딩 모드와 쓰기 마스크를 개별적으로 설정할 수 있습니다.

## 원문 미확인 사항

- `sourceFactorNew`·`destinationFactorNew`에 전달 가능한 전체 OpenGL 블렌딩 상수 목록 및 세부 수식(`help PsychAlphaBlending` 참조 필요): `미확인`
- `colorMaskNew`에 음수 또는 `logical` 배열 전달 시 동작과 `colorMaskOld`의 반환 자료형: `미확인`
- 앞선 블렌딩 인자를 유지한 채 `colorMaskNew`만 변경하기 위해 빈 행렬 `[]`을 전달할 수 있는지 여부: `미확인`

## 관련 함수

- `DrawDots`, `DrawLines`, `DrawTexture`
