# Add2DSeparableConvolutionToGLOperator — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Add2DSeparableConvolutionToGLOperator
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Add2DSeparableConvolutionToGLOperator — GLOperator에 분리형 2D 컨볼루션 필터 추가](../../docs/PsychGLImageProcessing/Add2DSeparableConvolutionToGLOperator.md)

---

##### > Psychtoolbox > PsychGLImageProcessing

```matlab
Add2DSeparableConvolutionToGLOperator(gloperator, kernel1, kernel2 [, opname] [, nrinputchannels] [, nroutchannels] [, debug] [, shadertype])
```

GL 연산자(`gloperator`)에 분리형(separable) 2D 컨볼루션(convolution) 커널 쌍을 추가합니다.

`kernel1`과 `kernel2`는 `m`과 `n`이 홀수인(예: `1`, `3`, `5`, `7`, `9`, ...) 부동소수점 숫자로 이루어진 단순 `1`×`n` 또는 `m`×`1` 행렬입니다. 커널 행렬의 각 원소는 컨볼루션의 가중치(weight factor)로 사용됩니다. 먼저 `kernel1`이 적용됩니다.

커널을 얻는 가장 간단한 방법은 `kernel = fspecial(...);` 함수를 사용하는 것입니다. `fspecial`은 MATLAB Image Processing Toolbox의 일부이며, 자세한 내용은 `help fspecial`을 참고합니다.

`opname`은 컨볼루션 연산의 선택적 이름으로, 디버깅을 돕기 위한 용도입니다.

`nrinputchannels`는 컨볼루션 입력으로 사용할 이미지 채널 수입니다. 가능한 값은 다음과 같습니다:
- `3`: 트루컬러(true-color) 이미지의 일부로 빨강(Red), 초록(Green), 파랑(Blue) 색상 채널이 제공되며, 알파(Alpha) 채널이 있더라도 컨볼루션에 사용하지 않고 변경 없이 그대로 통과시킵니다.
- `1`: 이미지가 컨볼루션용 휘도(luminance) 채널만 정의하며, (선택적인) 알파 채널은 변경 없이 그대로 통과시킵니다.
- `4`: 네 개 채널(Red, Green, Blue, Alpha)을 모두 컨볼루션에 사용합니다.

`nroutchannels`는 출력으로 컨볼루션할 채널 수입니다. 가능한 값은 다음과 같습니다:
- `3`: 빨강, 초록, 파랑 세 색상 채널 각각을 동일한 커널로 개별 컨볼루션합니다. (선택적인) 알파 채널은 변경 없이 그대로 통과시킵니다.
- `1`: 필터링된 휘도 채널과 (선택적인) 변경되지 않은 알파 채널을 출력합니다. 입력이 3채널 RGB 이미지인 경우, 컨볼루션 전에 RGB 이미지가 휘도로 변환됩니다.
- `4`: 네 개 채널을 모두 독립적으로 필터링합니다.

### 일반적인 설정 (Typical settings)

- RGB(A) 이미지 필터링: `nrinputchannels = 3`, `nroutchannels = 3`.
- RGB(A) 이미지를 회색조(grayscale)로 필터링: `nrinputchannels = 3`, `nroutchannels = 1`.
- 휘도(A) 이미지 필터링: `inputchannels = 1`, `filteredoutchannels = 1`.
- 4채널 데이터의 범용 필터링: `nrinputchannels = 4`, `nroutchannels = 4`.

`debug`는 선택적 디버그 플래그입니다. 0이 아닌 값으로 설정하면 셰이더(shader)에 관한 일부 디버그 정보를 출력합니다.

`shadertype`은 (선택) 연산자에 대해 선택할 내부 구현 유형입니다. 자신이 무엇을 하는지 정확히 알고 있지 않다면 이 매개변수는 그대로 두는 것이 좋습니다.

---

- 원문 파일 경로: `Psychtoolbox/PsychGLImageProcessing/Add2DSeparableConvolutionToGLOperator.m`
