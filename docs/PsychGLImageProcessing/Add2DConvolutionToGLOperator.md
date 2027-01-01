# Add2DConvolutionToGLOperator — GLOperator에 비분리 2D 컨볼루션 필터 추가

> 📘 원문 번역본: [Add2DConvolutionToGLOperator — 원문 충실 번역](../../docs-full-ko/PsychGLImageProcessing/Add2DConvolutionToGLOperator.md)

OpenGL 이미지 처리 연산자(`gloperator`)에 비분리(non-separable) 2D 컨볼루션 커널 셰이더를 추가합니다.

## 자주 쓰는 예시

```matlab
kernel = fspecial('gaussian', [5 5], 1.5);
glop = CreateGLOperator(win);
Add2DConvolutionToGLOperator(glop, kernel, 'GaussBlur', 3, 3);
filteredTex = Screen('TransformTexture', srcTex, glop);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `gloperator` | 컨볼루션 셰이더를 추가할 `GLOperator` 핸들 | 생략 불가 |
| `kernel` | 컨볼루션 가중치로 쓸 `m×n` 부동소수점 행렬 (`m`, `n`은 홀수, 예: `3×3`, `5×5`, `1×9`) | 생략 불가 |
| `opname` | 디버깅용 연산 이름 문자열 | 생략 가능 |
| `nrinputchannels` | 입력 채널 수 (`1`: 휘도, `3`: RGB, `4`: RGBA 전체; `1`·`3`은 알파 그대로 통과) | 생략 가능 |
| `nroutchannels` | 출력 채널 수 (`1`: 휘도 출력, `3`: RGB 각각 필터링, `4`: RGBA 독립 필터링) | 생략 가능 |
| `debug` | `0`이 아닌 값이면 셰이더 디버그 정보 출력 | 생략 가능 |
| `shadertype` | 내부 셰이더 구현 방식 (특별한 이유가 없으면 지정하지 않음) | 생략 가능 |

## 주의할 점

- 커널 행렬의 행과 열 크기(`m`, `n`)는 반드시 홀수여야 합니다. MATLAB Image Processing Toolbox의 `fspecial(...)`로 커널을 쉽게 만들 수 있습니다.
- 대표 채널 조합은 RGB(A) 필터링(`3`, `3`), RGB(A)→그레이스케일(`3`, `1`), 휘도(A) 필터링(`1`, `1`), 4채널 일반 필터링(`4`, `4`)입니다.
- 커널이 1D 수평·수직 커널 두 개로 분리 가능하다면 [Add2DSeparableConvolutionToGLOperator](Add2DSeparableConvolutionToGLOperator.md)가 더 효율적입니다.

---
<sub>출처: [psychtoolbox.org/docs/Add2DConvolutionToGLOperator](https://psychtoolbox.org/docs/Add2DConvolutionToGLOperator) · 확인: 2026-12-26 · 관련: [Add2DSeparableConvolutionToGLOperator](Add2DSeparableConvolutionToGLOperator.md), [CreateGLOperator](CreateGLOperator.md), [TransformTexture](../Screen/TransformTexture.md)</sub>
