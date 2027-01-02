# ConvolutionKernelTest — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/ConvolutionKernelTest
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [ConvolutionKernelTest — 2D 컨볼루션 셰이더 정확도·속도 벤치마크](../../docs/PsychTests/ConvolutionKernelTest.md)

---

##### > Psychtoolbox > PsychTests

```matlab
[passed difference speedup] = ConvolutionKernelTest(win, nrinchannels, nroutchannels, kernel1, kernel2, imgsize, shadertype, debug)
```

특정 커널(또는 커널 쌍)과 매개변수를 사용할 때 Psychtoolbox 이미징 파이프라인의 2D 컨볼루션 셰이더(convolution shaders)의 정확성과 정밀도를 테스트하고, 속도 벤치마크를 수행하며, 가장 빠른 구성을 반환합니다.

이 루틴은 주어진 컨볼루션 커널(또는 분리형 2패스 컨볼루션을 위한 커널 쌍)로부터 일련의 컨볼루션 셰이더를 생성하고 테스트합니다. 각 셰이더는 무작위 노이즈 휘도 이미지 행렬에 적용한 MATLAB/Octave `conv2` 함수의 결과와 비교됩니다. 컨볼루션된 출력 이미지의 어떤 위치에서도 `conv2` 결과와 PTB 결과의 차이가 1 단위를 넘지 않으면 해당 셰이더가 올바르게 작동하는 것으로 표시됩니다. 정확도(최대 차이)가 보고됩니다. 그런 다음 올바르게 작동하는 모든 셰이더에 대해 10초의 테스트 기간 동안 속도 벤치마크를 수행하고, MATLAB(CPU) 대비 GPU의 속도 향상 배수(speedup)를 결정하여 보고합니다. 마지막에는 주어진 커널에 대해 (정확성, 정밀도, 속도 측면에서) 최적의 구성을 보고하고 권장합니다.

이 루틴은 테스트하는 셰이더마다 최소 10초가 걸리므로 전체 테스트 실행에는 최소 `4*10 = 40`초, 그리고 설정 및 종료 시간을 포함해 약간 더 걸립니다. 진행 상황은 상태 메시지로 안내됩니다. 벤치마킹 도중에는 머신을 사용하거나 다른 애플리케이션을 실행하지 마십시오. 그렇지 않으면 GPU나 CPU 과부하로 인해 측정된 속도 향상 수치가 부정확해질 수 있습니다.

### 선택적 매개변수와 기본값 (Optional parameters and their defaults):

- `'win'`: 테스트할 온스크린 윈도우의 윈도우 핸들입니다. 지정하지 않으면 화면 `0`에 적합한 윈도우를 자동으로 엽니다.
- `'nrinchannels'`: 테스트 이미지의 색상 채널 수입니다. 기본값은 순수 휘도 컨볼루션을 위한 `1`입니다. 이 스크립트는 다채널 이미지에서도 항상 첫 번째 채널(빨강/휘도)에 대해서만 정확성/정밀도를 테스트하지만, 채널 선택은 전반적인 정확성과 속도에 영향을 미칩니다.
- `'nroutchannels'`: 컨볼루션에서 출력되는 이미지 채널 수입니다. 기본값 `1` == 컨볼루션 후 결과를 RGB 채널에 복제하고 `Alpha`는 그대로 통과. `3` == RGB를 개별 컨볼루션하고 `Alpha`는 통과. `4` == RGBA를 각각 개별 컨볼루션.
- `'kernel1'` == 2D 커널 또는 분리형 모드에서의 첫 번째 1D 커널.
- `'kernel2'` == 분리형 컨볼루션 테스트에서 두 번째 패스용 1D 커널.
- `'imgsize'` == 무작위 노이즈 테스트 이미지의 크기(기본값 = `512x512`) 또는 테스트할 MATLAB 이미지 행렬.
- `'shadertype'` == 모드 ID 벡터: 벡터 안의 모든 모드를 테스트합니다. 기본적으로 모든 `shadertype`, 즉 `shadertype = [0 1 2 3]`을 테스트합니다. PTB는 서로 다른 컨볼루션 구현(`0, 1, 2, 3`)을 제공하며, 주어진 하드웨어와 커널에 따라 정확도와 성능이 다를 수 있습니다. 이 벡터에 제공된 셰이더들이 서로 비교 테스트됩니다.
- `'debug'`: 기본값은 `0`(출력 없음)입니다. MATLAB 창에 출력할 디버그 메시지의 양을 지정합니다.

이 스크립트는 아직 완전히 완성되지 않았습니다(THIS SCRIPT IS NOT COMPLETELY FINISHED YET).

---

- 원문 파일 경로: `Psychtoolbox/PsychTests/ConvolutionKernelTest.m`
