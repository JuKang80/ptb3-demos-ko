# ConvolutionKernelTest — 2D 컨볼루션 셰이더 정확도·속도 벤치마크

> 📘 원문 번역본: [ConvolutionKernelTest — 원문 충실 번역](../../docs-full-ko/PsychTests/ConvolutionKernelTest.md)

Psychtoolbox 이미징 파이프라인의 2D 컨볼루션 셰이더 결과를 MATLAB/Octave `conv2`와 비교해 정확도를 검증하고, GPU 대 CPU 속도 향상을 측정해 최적 설정을 추천하는 함수입니다.

## 자주 쓰는 예시

```matlab
kernel2D = ones(5, 5) / 25;
[passed, maxDiff, speedup] = ConvolutionKernelTest([], 1, 1, kernel2D);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `win` | 테스트에 사용할 온스크린 창 핸들(또는 화면 번호) | 최대 번호 화면에 창 자동 생성 |
| `nrinchannels` | 입력 이미지 채널 수(`1`: 휘도) | `1` |
| `nroutchannels` | 출력 채널 수(`1`: RGB 복제·Alpha 통과, `3`: RGB 개별, `4`: RGBA 개별) | `1` |
| `kernel1` | 2D 컨볼루션 커널 또는 분리 가능 모드의 첫 번째 1D 커널 | 생략 불가 |
| `kernel2` | 분리 가능 2패스 컨볼루션의 두 번째 1D 커널 | `[]` (단일 패스 2D) |
| `imgsize` | 무작위 노이즈 테스트 이미지 크기(스칼라) 또는 직접 전달할 이미지 행렬 | `512` (`512x512`) |
| `shadertype` | 비교할 셰이더 모드 ID 벡터(`0`, `1`, `2`, `3`) | `[0 1 2 3]` |
| `debug` | MATLAB 콘솔 디버그 출력 수준(`0`: 출력 없음) | `0` |

## 주의할 점

- `conv2` 대비 모든 픽셀 오차가 1 단위 이하일 때 통과로 판정하며, 다채널 이미지에서도 정확도 검사는 첫 채널(빨강/휘도) 기준입니다.
- 셰이더 모드당 최소 10초씩 벤치마크하므로 기본 4종 실행에 최소 40초 이상 걸립니다. 속도 측정이 왜곡되지 않도록 실행 중에는 다른 애플리케이션을 실행하거나 컴퓨터를 조작하지 않는 것이 좋습니다.
- 스크립트는 미완성 상태로 표기되어 있습니다. 파일 위치는 `Psychtoolbox/PsychTests/ConvolutionKernelTest.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/ConvolutionKernelTest](https://psychtoolbox.org/docs/ConvolutionKernelTest) · 확인: 2026-12-25 · 관련: [CreateGLOperator](../PsychGLImageProcessing/CreateGLOperator.md), [Add2DConvolutionToGLOperator](../PsychGLImageProcessing/Add2DConvolutionToGLOperator.md), [Add2DSeparableConvolutionToGLOperator](../PsychGLImageProcessing/Add2DSeparableConvolutionToGLOperator.md)</sub>
