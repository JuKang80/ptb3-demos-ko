# DriftDemo6 — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/DriftDemo6
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [DriftDemo6 — GLSL 셰이더로 두 이동 격자 합치기 데모](../../docs/PsychDemos/DriftDemo6.md)

---

##### > Psychtoolbox > PsychDemos

```matlab
function DriftDemo6(angle, cyclespersecond, f)
```

이 데모는 `Screen('DrawTexture')`와 GLSL 텍스처 그리기 셰이더(GLSL texture draw shaders)를 함께 사용해 두 개의 이동 격자를 효율적으로 결합하는 방법을 보여 줍니다.

원형 조리개(circular aperture)를 통해 이동 사인 격자를 표시하며, 이 격자는 다른 방위를 가진 두 번째 이동 격자를 보여 주는 고리 모양 영역(annulus, ring)으로 둘러싸여 있습니다.

키를 누르거나 60초가 지나면 데모가 종료됩니다.

이 데모는 셰이딩(shading)을 지원하는 최신 그래픽 하드웨어가 필요하며, 그렇지 않으면 실행을 중단합니다.

이전 데모들과 달리, 격자를 먼저 그린 뒤 두 번째 패스에서 조리개를 적용하는 대신 격자 텍스처를 그리는 동안 단일 그리기 패스(single drawing pass)에서 조리개를 적용합니다. 이 방식은 이중 패스(dual-pass) 방식보다 더 간단하고 빠릅니다. 이를 위해 단일 텍스처의 휘도 채널(luminance channel)에는 격자 패턴을 저장하고, **같은 텍스처**의 알파 채널(alpha channel)에는 알파 마스크를 저장합니다. 그리기 도중 `MakeTextureDrawShader()`로 생성한 특수 텍스처 필터 셰이더를 적용합니다. 이 셰이더는 텍스처의 알파 채널을 휘도(또는 RGB) 채널과 분리해 처리합니다. 즉, 알파 채널은 그대로("as is") 적용하되, 텍스처의 휘도 또는 RGB 채널에만 일정한 이동(shift)을 적용합니다.

이 과정을 두 번째 마스킹 텍스처에도 반복해 서로 다른 두 이동 격자를 중첩(superimpose)해 표시합니다.

구형 하드웨어에서도 영리한 알파 블렌딩을 통해 동일한 효과를 얻을 수 있습니다(예: `DriftDemo5` 참고). 이 데모의 목적은 그리기 과정에서 텍스처를 더 효율적으로 조작하기 위해 GLSL 셰이더를 사용하는 방법을 보여 주는 데 있습니다.

### 매개변수 (Parameters)

- `angle`: 수직 방향에 대한 격자들의 각도입니다.
- `cyclespersecond`: 초당 주기 수(cycles per second) 단위의 격자 이동 속도입니다.
- `f`: 픽셀당 주기 수(cycles per pixel) 단위의 격자 공간 주파수입니다.

참고 항목(see also): `PsychDemos`, `MovieDemo`

---

- 원문 파일 경로: `Psychtoolbox/PsychDemos/DriftDemo6.m`
