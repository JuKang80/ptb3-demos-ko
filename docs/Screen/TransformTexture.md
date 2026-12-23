# Screen('TransformTexture')

- **원문 URL**: https://psychtoolbox.org/docs/Screen-TransformTexture
- **확인 날짜**: 2026-12-24
- **번역 범위**: 공식 `Screen('TransformTexture')` 문서 전체 요약·재구성 (입력·출력 **텍스처** 지정 및 재활용, `transformProxyPtr` 훅 체인, `specialFlags`, `PsychGLImageProcessing` 안내). 단, `specialFlags` 기본값·상수 수치 및 부적합한 `targetTexture` 처리 방식은 원문 미기재(`미확인`).

## 개요

`Screen('TransformTexture')`는 원본 **텍스처** `sourceTexture`에 영상 처리 연산을 적용하고, 결과를 `targetTexture`(지정된 경우) 또는 새 **텍스처**(미지정 시)에 저장한 뒤 처리된 텍스처 핸들 `transtexid`를 반환합니다.

```matlab
transtexid = Screen('TransformTexture', sourceTexture, transformProxyPtr [, sourceTexture2][, targetTexture] [, specialFlags]);
```

- **[역주]** 시그니처의 `[, sourceTexture2][, targetTexture]` 사이에 공백이 빠져 있습니다.

## 주요 인자 및 동작

### 1. 입력 텍스처와 프록시 객체

- **`sourceTexture`**: 영상 처리를 적용할 기본 입력 **텍스처** 핸들.
- **`transformProxyPtr`**: 적용할 영상 처리 연산이 정의된 프록시 객체 핸들. 실제 연산은 해당 프록시 객체의 `'UserDefinedBlit'` 처리 훅 체인(processing hook chain)에 정의됩니다.
- **`sourceTexture2`** (선택): 함께 참조할 보조 입력 **텍스처** 핸들(예: 룩업 테이블(LUT) 또는 스테레오 처리용 두 번째 이미지).

### 2. 출력 텍스처 (`targetTexture`)와 재활용 전략

- `targetTexture`를 전달했고 적합하다면 반환되는 `transtexid`는 `targetTexture`와 동일한 핸들입니다.
- **반복 처리 최적화**: 반복적으로 영상 처리를 수행할 때는 이전 `Screen('TransformTexture')` 호출이 반환한 `transtexid`를 다음 호출의 `targetTexture`로 다시 전달하면 같은 컨테이너를 재활용해 효율을 극대화할 수 있습니다.
- **첫 호출 패턴**: 최초 호출 시 `targetTexture`에 빈 행렬 `[]`을 전달하면 함수가 최적의 출력 형식을 자동으로 선택합니다.
- **직접 생성한 `targetTexture` 전달 시**: `Screen('MakeTexture')`보다 `Screen('OpenOffscreenWindow')`로 생성한 핸들을 전달하는 편이 약간 더 효율적입니다.

### 3. `specialFlags` (선택)

| 플래그 | 동작 및 유의사항 |
|---|---|
| `kPsychAssumeTextureNormalized` | 원본 텍스처가 이미 정규화된 정립(upright) 방향이라고 가정해 처리 속도를 높임. 실제로 정규화되지 않았고 영상 처리 연산이 비등방성(non-isotropic)이면 잘못된 결과가 나오므로 주의 필요 |
| `2` | 결과 **텍스처** `transtexid`를 고정밀 그리기용으로 생성·설정(자세한 내용은 `Screen('MakeTexture')`의 동일 설정 참고) |

- 원문 그대로: `specialFlags == 2` 안내에 `"see same setting in Screen('MakeTexture')"`, 추가 안내에 `"Read 'help PsychGLImageProcessing' for more infos"`라고 적혀 있습니다.
- **[역주]** (1) `"see same setting"`에 정관사 `"the"`(`see the same setting`)가 빠져 있습니다. (2) `"more infos"`는 불가산 명사 `information`/`info`를 복수형으로 쓴 비표준 표현입니다.

## 추가 참고

구체적인 사용법은 MATLAB/Octave에서 `help PsychGLImageProcessing`을 참고합니다.

## 원문 미확인 사항

- `specialFlags` 생략 시 기본값, `kPsychAssumeTextureNormalized`의 숫자 상수 값, 및 두 플래그의 조합 방식: `미확인`
- 전달한 `targetTexture`가 부적합할 때의 동작(새 텍스처 자동 생성 vs 오류 발생): `미확인`
- `transformProxyPtr` 생성 및 `'UserDefinedBlit'` 훅 등록의 구체적 호출 절차(본 원문 미기재, `help PsychGLImageProcessing` 참조): `미확인`

## 관련 함수

- 원문 `See also` 목록 비어 있음
  - **[역주]** 공식 페이지의 `###See also:` 섹션에 나열된 항목이 없습니다. 본문에서 언급된 관련 함수·도움말은 `Screen('OpenOffscreenWindow')`, `Screen('MakeTexture')`, `PsychGLImageProcessing`입니다.
