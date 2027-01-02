# PsychOpenXRCore('GetNextTextureHandle') — 다음 대상 텍스처 핸들 반환

OpenXR 장치의 다음 프레임을 렌더링할 스왑체인 `GL_TEXTURE_2D` 텍스처 오브젝트 핸들을 가져옵니다.

## 자주 쓰는 예시

```matlab
texObjectHandle = PsychOpenXRCore('GetNextTextureHandle', openxrPtr, 0);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `openxrPtr` | OpenXR 장치 핸들 | 필수 |
| `eye` | 대상 눈(`0`=왼쪽/단안, `1`=오른쪽) | 필수 |
| `texObjectHandle` *(반환)* | 다음 렌더 대상 `GL_TEXTURE_2D` 핸들(사용 중이면 `-1`) | — |

## 주의할 점

- 스왑체인 텍스처가 아직 사용 중(busy)이면 `-1`을 반환하며, 보통 Psychtoolbox 내부 렌더링 파이프라인에서 호출합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychOpenXRCore-GetNextTextureHandle](https://psychtoolbox.org/docs/PsychOpenXRCore-GetNextTextureHandle) · 확인: 2026-12-24 · 관련: [PsychOpenXRCore](PsychOpenXRCore.md), [PsychOpenXRCore('CreateRenderTextureChain')](PsychOpenXRCore-CreateRenderTextureChain.md), [PsychOpenXRCore('PresentFrame')](PsychOpenXRCore-PresentFrame.md)</sub>
