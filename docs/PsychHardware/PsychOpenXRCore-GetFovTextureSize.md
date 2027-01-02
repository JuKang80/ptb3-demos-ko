# PsychOpenXRCore('GetFovTextureSize') — 권장 렌더버퍼 크기 반환

OpenXR 장치의 한쪽 눈 클라이언트 렌더버퍼 권장 해상도와 MSAA 샘플 수 한계를 조회합니다.

## 자주 쓰는 예시

```matlab
[width, height, recMSAA, maxMSAA, maxWidth, maxHeight] = ...
    PsychOpenXRCore('GetFovTextureSize', openxrPtr, 0);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `openxrPtr` | OpenXR 장치 핸들 | 필수 |
| `eye` | 조회할 눈(`0`=왼쪽, `1`=오른쪽) | 필수 |
| `width`, `height` *(반환)* | 프레임버퍼 권장 너비와 높이(픽셀) | — |
| `recMSAASamples` *(반환)* | MSAA 안티앨리어싱 권장 샘플 수(`1`보다 크면 MSAA 사용 권장) | — |
| `maxMSAASamples` *(반환)* | 런타임이 지원하는 최대 MSAA 샘플 수 | — |
| `maxWidth`, `maxHeight` *(반환)* | 런타임이 지원하는 프레임버퍼 최대 너비와 높이(픽셀) | — |

## 주의할 점

- 일반적으로 `PsychVRHMD`·`PsychOpenXR` 내부 파이프라인이 스왑체인 텍스처 크기를 정할 때 호출합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychOpenXRCore-GetFovTextureSize](https://psychtoolbox.org/docs/PsychOpenXRCore-GetFovTextureSize) · 확인: 2026-12-24 · 관련: [PsychOpenXRCore](PsychOpenXRCore.md), [PsychOpenXRCore('CreateRenderTextureChain')](PsychOpenXRCore-CreateRenderTextureChain.md)</sub>
