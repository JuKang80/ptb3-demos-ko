# CreateResolutionPyramid — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/CreateResolutionPyramid
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [CreateResolutionPyramid — 텍스처용 OpenGL 밉맵(Mip-Map) 해상도 피라미드 생성](../../docs/PsychGLImageProcessing/CreateResolutionPyramid.md)

---

##### > Psychtoolbox > PsychGLImageProcessing

지정한 텍스처에 대한 밉맵(mip-map) 이미지 해상도 피라미드를 구축합니다.

```matlab
CreateResolutionPyramid(tex [, glsl=0][, usebilinear=0])
```

`tex`는 반드시 `GL_TEXTURE_2D` 유형의 텍스처 또는 오프스크린 창(즉, `specialFlags`를 `1`로 설정해 생성한 것)에 대한 `Screen()` 텍스처 핸들 또는 오프스크린 창 핸들이어야 합니다. 이 함수는 `tex`의 이미지 내용을 `1x1` 픽셀 크기 이미지까지 단계적으로 다운샘플링하여 OpenGL 밉맵 해상도 피라미드를 생성합니다. `glsl`에 셰이더 핸들을 제공하면 해당 셰이더를 사용해 다운샘플링을 수행하며, 그렇지 않으면 각 피라미드 단계에 이중선형 필터링(bilinear filtering)을 사용합니다. `usebilinear`를 `1`로 설정하면 셰이더에 선형 보간된 샘플을 공급하고, 그렇지 않으면 최근접 이웃(nearest neighbour) 샘플을 공급합니다.

`Screen('DrawTexture')`가 직접 만든 이미지 피라미드를 자체 자동 생성 피라미드로 덮어쓰지 않도록 `specialFlags` 플래그 `8` 또는 `16`을 함께 설정하는 것이 좋습니다.

이 함수가 동작하려면 최신 GLSL 셰이딩을 지원하는 그래픽 카드가 필요합니다.

---

- 원문 파일 경로: `Psychtoolbox/PsychGLImageProcessing/CreateResolutionPyramid.m`
