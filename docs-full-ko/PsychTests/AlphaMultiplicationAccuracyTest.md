# AlphaMultiplicationAccuracyTest — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/AlphaMultiplicationAccuracyTest
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [AlphaMultiplicationAccuracyTest — Alpha 곱셈 중간값 정확도 측정](../../docs/PsychTests/AlphaMultiplicationAccuracyTest.md)

---

##### > Psychtoolbox > PsychTests

```matlab
[maximumError, roundTypeStr, independentFlag]=AlphaMultiplicationAccuracyTest([screenNumber])
```

`Alpha` 블렌딩 곱셈의 정확도를 테스트합니다. OpenGL은 `0`과 `1` 값에 대해서만 `Alpha` 곱셈의 완벽한 정확도를 보장합니다. `AlphaMultiplicationAccuracyTest`는 중간값들의 정확도를 측정합니다.

반환 인자 `"maximumError"`는 OpenGL `Alpha` 곱셈 결과와 MATLAB에서 배정밀도 부동소수점 곱셈을 사용해 시뮬레이션한 `Alpha` 블렌딩 결과 사이의 최대 부호 없는 차이(maximum unsigned difference)입니다.

### `maximumError`의 값은 세 범주로 나뉩니다:

- `0 <= maximumError < 0.5`: OpenGL이 가장 가까운 정수로 반올림(round)합니다. 단일 곱셈에서는 정확도 손실이 없습니다.
- `0.5 <= maximumError < 1`: OpenGL이 버림(truncate) 또는 올림(round up)을 수행합니다. 단일 곱셈의 경우, 부동소수점 값으로 휘도를 곱하고 반올림할 때보다 정확도가 255분의 0.5만큼 더 어긋납니다.
- `maximumError >= 1`: 무언가 잘못되었습니다.

`AlphaMultiplicationAccuracyTest`는 OpenGL `Alpha` 곱셈이 가장 가까운 정수로 반올림하는지, 내림하는지, 올림하는지를 판별하려고 시도하며, `"roundTypeStr"`에 이를 나타내는 문자열(`"round"`, `"floor"`, 또는 `"ceil"`)을 반환합니다. `AlphaMultiplicationAccuracyTest`가 반올림 방식을 판별할 수 없으면 `"unknown"`을 반환합니다.

`AlphaMultiplicationAccuracyTest`는 또한 곱셈 오차가 블렌딩 인자 문자열(blending factor string)과 블렌딩 표면(blending surface)의 선택에 독립적인지 테스트하고, 그 결과에 따라 반환 인자 `"independentFlag"`를 설정합니다.

OpenGL에서는 픽셀 색상 성분이 최종적으로 비디오 RAM에 8비트 정수로 인코딩되므로, OpenGL `Alpha` 곱셈의 결과는 부동소수점 계산으로 예측한 값보다 정확도가 떨어집니다. OpenGL이 가장 가까운 정수로 반올림한다면 `Alpha` 곱셈 오차는 0.5 미만이 됩니다. 이것이 픽셀 색상 성분의 정밀도 한계입니다. 따라서 `Alpha` 블렌딩이 가장 가까운 정수로 반올림할 때, OpenGL `Alpha` 블렌딩으로 손실되는 정확도는 MATLAB에서 부동소수점 정밀도로 픽셀 값을 계산한 뒤 표시를 위해 정수 픽셀 값으로 반올림할 때보다 더 크지 않습니다.

오차는 누적되며, 이전 곱셈의 곱이 다음 곱셈의 인수가 되는 반복적 `Alpha` 곱셈에서는 최선의 반올림 경우(`0 <= maximumError < 0.5`)에서도 큰 오차가 발생할 수 있다는 점에 유의하십시오. 또한 소스 표면과 대상 표면이 더해지기 전에 둘 다 곱해질 수 있으므로, 단일 `Alpha` 블렌딩 연산에서도 두 번의 곱셈이 발생할 수 있다는 점에 유의하십시오.

OpenGL이 이를 보장하지 않기 때문에 블렌딩 정확도를 테스트합니다. `Alpha` 곱셈에 대한 OpenGL 정책은 여기에 요약되어 있습니다:

https://msdn.microsoft.com/library/default.asp?url=/library/en-us/opengl/glfunc01_4vs3.asp

```text
    "Despite the apparent precision of the above equations, blending
    arithmetic is not exactly specified, because blending operates with
    imprecise integer color values. However, a blend factor that should be
    equal to one is guaranteed not to modify its multiplicand, and a blend
    factor equal to zero reduces its multiplicand to zero."
```

(번역: "위 수식들이 겉보기에는 정밀해 보이지만, 블렌딩은 정밀하지 않은 정수 색상 값으로 동작하므로 블렌딩 연산은 정확하게 규정되어 있지 않습니다. 다만 1이어야 하는 블렌드 인자는 피승수를 변경하지 않음이 보장되며, 0인 블렌드 인자는 피승수를 0으로 만듭니다.")

관련 항목: `AlphaBlendingTest`, `PsychAlphaBlending`

---

- 원문 파일 경로: `Psychtoolbox/PsychTests/AlphaMultiplicationAccuracyTest.m`
