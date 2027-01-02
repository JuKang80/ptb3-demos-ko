# PsychOpenXRCore('CreateRenderTextureChain') — 텍스처 프레젠트 체인 생성

OpenXR 장치의 한쪽 눈 출력 이미지를 컴포지터에 제출할 스왑체인 텍스처 열을 생성합니다.

## 자주 쓰는 예시

```matlab
[width, height, numTextures, imageFormat] = PsychOpenXRCore( ...
    'CreateRenderTextureChain', openxrPtr, 0, width, height, 0, 1);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `openxrPtr` | OpenXR 장치 핸들 | 필수 |
| `eye` | 대상 눈(`0`=왼쪽/단안, `1`=오른쪽) | 필수 |
| `width` | 한쪽 눈 렌더 텍스처 너비(픽셀; 반환 시 실제 선택된 너비) | 필수 |
| `height` | 한쪽 눈 렌더 텍스처 높이(픽셀; 반환 시 실제 선택된 높이) | 필수 |
| `floatFormat` | 텍스처 형식(`0`=RGBA8 sRGB, `1`=선형 16 bpc half-float RGBA16F) | 필수 |
| `numMSAASamples` | 텍셀당 MSAA 샘플 수(최소 `1`) | 필수 |
| `numTextures` *(반환)* | 스왑체인 내 컴포지터 텍스처 총 개수 | — |
| `imageFormat` *(반환)* | 스왑체인 텍스처에 선택된 OpenGL 내부 텍스처 형식 | — |

## 주의할 점

- `eye = 0` 체인만 만들면 `Screen()` stereomode 0(단안)으로 동작해 양안에 같은 영상을 보여주며, `eye = 1` 체인을 추가하면 stereomode 12(입체)로 전환됩니다.
- 입체 모드에서는 왼쪽 눈과 오른쪽 눈에 동일한 `width`와 `height`를 지정해야 합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychOpenXRCore-CreateRenderTextureChain](https://psychtoolbox.org/docs/PsychOpenXRCore-CreateRenderTextureChain) · 확인: 2026-12-24 · 관련: [PsychOpenXRCore](PsychOpenXRCore.md), [PsychOpenXRCore('GetNextTextureHandle')](PsychOpenXRCore-GetNextTextureHandle.md), [PsychOpenXRCore('GetFovTextureSize')](PsychOpenXRCore-GetFovTextureSize.md)</sub>
