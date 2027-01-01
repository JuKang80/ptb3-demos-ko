# Add2DSeparableConvolutionToGLOperator — GLOperator에 분리형 2D 컨볼루션 필터 추가

> 📘 원문 번역본: [Add2DSeparableConvolutionToGLOperator — 원문 충실 번역](../../docs-full-ko/PsychGLImageProcessing/Add2DSeparableConvolutionToGLOperator.md)

`GLOperator`에 두 개의 1D 커널(`kernel1`, `kernel2`)을 순차 적용하는 분리형(separable) 2D 컨볼루션 연산을 추가합니다.

## 자주 쓰는 예시

```matlab
k1 = fspecial('gaussian', [1 9], 2);
k2 = fspecial('gaussian', [9 1], 2);
glop = CreateGLOperator(win, kPsychNeedDualPass);
Add2DSeparableConvolutionToGLOperator(glop, k1, k2, 'SepGauss', 3, 3);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `gloperator` | 연산을 추가할 `GLOperator` 핸들 | 생략 불가 |
| `kernel1` | 첫 번째로 적용할 `1×n` 또는 `m×1` 홀수 길이 부동소수점 커널 | 생략 불가 |
| `kernel2` | 두 번째로 적용할 `1×n` 또는 `m×1` 홀수 길이 부동소수점 커널 | 생략 불가 |
| `opname` | 디버깅용 연산 이름 문자열 | 생략 가능 |
| `nrinputchannels` | 입력 채널 수 (`1`: 휘도, `3`: RGB, `4`: RGBA 전체; `1`·`3`은 알파 유지) | 생략 가능 |
| `nroutchannels` | 출력 채널 수 (`1`: 휘도, `3`: RGB 각각 필터링, `4`: RGBA 독립 필터링) | 생략 가능 |
| `debug` | `0`이 아닌 값이면 셰이더 디버그 정보 출력 | 생략 가능 |
| `shadertype` | 내부 셰이더 구현 방식 (특별한 이유가 없으면 기본값 사용) | 생략 가능 |

## 주의할 점

- 두 번의 1D 패스로 실행되므로 `CreateGLOperator` 생성 시 `kPsychNeedDualPass` (다른 연산이 함께 있으면 `kPsychNeedMultiPass`) 플래그를 지정해야 합니다.
- `kernel1`과 `kernel2`는 길이가 홀수인 1차원 벡터 형태(`1×n` 또는 `m×1`)여야 합니다.
- 분리 불가능한 일반 2D 커널에는 [Add2DConvolutionToGLOperator](Add2DConvolutionToGLOperator.md)를 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/Add2DSeparableConvolutionToGLOperator](https://psychtoolbox.org/docs/Add2DSeparableConvolutionToGLOperator) · 확인: 2026-12-26 · 관련: [Add2DConvolutionToGLOperator](Add2DConvolutionToGLOperator.md), [CreateGLOperator](CreateGLOperator.md), [TransformTexture](../Screen/TransformTexture.md)</sub>
