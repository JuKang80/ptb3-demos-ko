# PsychOculusVRCore('GetFovTextureSize') — 눈별 권장 렌더버퍼 크기 조회

> 📘 원문 번역본: [PsychOculusVRCore('GetFovTextureSize') — 원문 충실 번역](../../docs-full-ko/PsychHardware/PsychOculusVRCore-GetFovTextureSize.md)

지정한 눈과 시야각(FOV)·해상도 배율 설정에 맞는 클라이언트 렌더버퍼의 최소 권장 픽셀 크기와 적용된 시야각을 반환합니다.

## 자주 쓰는 예시

```matlab
[width, height, fovPort] = PsychOculusVRCore('GetFovTextureSize', oculusPtr, 0, [], 1.0);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `oculusPtr` | Oculus 장치 핸들 | 필수 |
| `eye` | 눈 인덱스 (`0`=왼쪽 눈, `1`=오른쪽 눈) | 필수 |
| `fov` | 시선 기준 시야각 `[leftdeg, rightdeg, updeg, downdeg]`(도 단위) | Oculus 런타임 권장값 |
| `pixelsPerDisplay` | 왜곡 중심 기준 렌더 타깃 픽셀 대비 디스플레이 픽셀 비율 | `1.0` |
| `width`, `height`, `fovPort` *(반환)* | 권장 프레임버퍼 최소 너비·높이(픽셀) / 최종 적용 시야각(도 단위) | — |

## 주의할 점

- `fov`를 생략하면 현재 선택된 Oculus 사용자 프로필에 맞는 런타임 권장 시야각을 사용합니다.
- `pixelsPerDisplay`를 `1.0`보다 낮추면 화질은 감소하지만 렌더링 성능을 높일 수 있습니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychOculusVRCore-GetFovTextureSize](https://psychtoolbox.org/docs/PsychOculusVRCore-GetFovTextureSize) · 확인: 2026-12-24 · 관련: [PsychOculusVRCore](PsychOculusVRCore.md), [PsychOculusVRCore('GetUndistortionParameters')](PsychOculusVRCore-GetUndistortionParameters.md)</sub>
