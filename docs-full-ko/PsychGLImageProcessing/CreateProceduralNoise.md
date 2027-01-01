# CreateProceduralNoise — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/CreateProceduralNoise
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [CreateProceduralNoise — GPU 실시간 노이즈 패치 프로시저럴 텍스처 생성](../../docs/PsychGLImageProcessing/CreateProceduralNoise.md)

---

##### > Psychtoolbox > PsychGLImageProcessing

```matlab
[noiseid, noiserect] = CreateProceduralNoise(windowPtr, width, height [, noiseType='ClassicPerlin'][, backgroundColorOffset =(0,0,0,0)][, param1][, param2, ...])
```

최신 그래픽 하드웨어에서 매우 빠르고 효율적인 방식으로 랜덤 노이즈(random noise) 자극 패치를 그릴 수 있는 프로시저럴 텍스처(procedural texture)를 생성합니다.

이 함수는 OpenGL 셰이딩 언어와 버텍스·프래그먼트 셰이더를 지원하는 GPU에서 동작합니다. 사용 예시는 `ProceduralNoiseDemo`를 참고합니다.

### 매개변수와 의미 (Parameters and their meaning)

- `windowPtr`: 온스크린 창의 핸들입니다.
- `width` × `height`: 노이즈 패치의 최대 2D 크기(픽셀 단위)입니다.
- `noiseType`: 사용할 노이즈 함수의 이름이며 기본값은 `'ClassicPerlin'`입니다. 현재 다음 노이즈 유형이 지원됩니다:
  - `'Perlin'`: 대략적으로 가우시안 분포를 따르는 Perlin 노이즈를 생성합니다.
  - `'ClassicPerlin'`: `'Perlin'`과 유사하지만 고전적 구현(classic implementation)을 사용합니다.
- `backgroundColorOffset`: 선택 인자이며 기본값은 `[0 0 0 0]`입니다. 그려질 자극의 최종 RGBA 색상에 그리기 직전 더해지는 RGBA 오프셋 색상입니다.
- `param1` … `paramN`: 해당 노이즈 함수에 특화된 매개변수입니다.

이 함수는 다른 모든 텍스처 핸들과 마찬가지로 `Screen('DrawTexture(s)', windowPtr, noiseid, ...)` 함수에 전달할 수 있는 프로시저럴 텍스처 핸들 `noiseid`를 반환합니다. `noiserect`는 노이즈 텍스처 지지 영역의 크기를 나타내는 사각형입니다.

### 단일 노이즈 패치를 그리는 일반적인 호출 예시 (A typical invocation to draw a single noise patch may look like this)

```matlab
Screen('DrawTexture', windowPtr, noiseid, [], dstRect, [], [], [], modulateColor, [], [], [contrast, seed, 0, 0]);
```

패치 `noiseid`를 창 `windowPtr`의 `dstRect` 위치에 그립니다(`dstRect`를 `[]`로 설정하면 화면 중앙에 그립니다). 공간 왜곡을 피하려면 `dstRect`의 크기가 `noiserect`와 반드시 같아야 합니다! 예를 들어 `dstRect = OffsetRect(noiserect, xc, yc)`를 사용해 패치의 중심을 화면 좌표 `(xc, yc)`에 배치할 수 있습니다.

- `modulateColor`: 노이즈 패치의 기본 색상입니다. 기본값은 흰색으로, 즉 노이즈는 색상이 없고 휘도(luminance)만 가집니다. `[255 0 0]`으로 설정하면 붉은빛의 노이즈를 얻습니다.
- `contrast`: 강도 단위(intensity units)로 나타낸 패치의 진폭으로, 난수 값을 색상 값으로 변환하기 전에 곱하는 계수입니다. 여기서 `contrast`라는 용어는 다소 오해의 소지가 있을 수 있습니다.
- `seed`: 의사난수(pseudo-random) 패치를 그릴 때 사용할 난수 시드(random seed)를 정의합니다.

서로 다른 패치를 동시에 여러 개 그릴 때는 `Screen('DrawTexture', ...);` 대신 `Screen('DrawTextures', ...);` 함수를 올바르게 사용해야 합니다. 훨씬 더 빠릅니다!

---

- 원문 파일 경로: `Psychtoolbox/PsychGLImageProcessing/CreateProceduralNoise.m`
