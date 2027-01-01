# CreateResolutionPyramid — 텍스처용 OpenGL 밉맵(Mip-Map) 해상도 피라미드 생성

> 📘 원문 번역본: [CreateResolutionPyramid — 원문 충실 번역](../../docs-full-ko/PsychGLImageProcessing/CreateResolutionPyramid.md)

`GL_TEXTURE_2D` 텍스처나 오프스크린 창을 `1×1` 크기까지 단계적으로 다운샘플링해 OpenGL 밉맵(mip-map) 해상도 피라미드를 구축합니다.

## 자주 쓰는 예시

```matlab
% specialFlags=1(GL_TEXTURE_2D)로 텍스처 생성 후 밉맵 피라미드 구축
tex = Screen('MakeTexture', win, img, [], 1);
CreateResolutionPyramid(tex);
% 사용자 정의 셰이더와 이중선형 샘플링 사용 시
CreateResolutionPyramid(tex, customShader, 1);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `tex` | `specialFlags=1`(`GL_TEXTURE_2D`)로 생성한 텍스처 또는 오프스크린 창 핸들 | 생략 불가 |
| `glsl` | 다운샘플링에 사용할 사용자 정의 GLSL 셰이더 핸들 (`0`이면 기본 이중선형 필터 사용) | `0` |
| `usebilinear` | `glsl` 사용 시 입력 샘플링 방식 (`1`: 선형 보간, `0`: 최근접 이웃) | `0` |

## 주의할 점

- `tex`는 반드시 `specialFlags`에 `1`을 지정해 `GL_TEXTURE_2D` 형식으로 만든 텍스처나 오프스크린 창이어야 합니다.
- `Screen('DrawTexture')`가 직접 만든 피라미드를 자동 생성 밉맵으로 덮어쓰지 않도록 `specialFlags`에 `8` 또는 `16`을 함께 설정하는 것이 좋습니다.
- GLSL 셰이더를 지원하는 그래픽카드가 필요합니다.

---
<sub>출처: [psychtoolbox.org/docs/CreateResolutionPyramid](https://psychtoolbox.org/docs/CreateResolutionPyramid) · 확인: 2026-12-26 · 관련: [MakeTexture](../Screen/MakeTexture.md), [DrawTexture](../Screen/DrawTexture.md)</sub>
