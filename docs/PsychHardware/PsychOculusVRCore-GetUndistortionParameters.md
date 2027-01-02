# PsychOculusVRCore('GetUndistortionParameters') — 광학 왜곡 보정 파라미터 조회

> 📘 원문 번역본: [PsychOculusVRCore('GetUndistortionParameters') — 원문 충실 번역](../../docs-full-ko/PsychHardware/PsychOculusVRCore-GetUndistortionParameters.md)

지정한 Oculus 장치와 눈의 렌즈 기하 왜곡 보정(undistortion) 메시·UV 변환·눈 오프셋 파라미터를 반환합니다.

## 자주 쓰는 예시

```matlab
[w, h, vx, vy, vw, vh, pptax, pptay, sx, sy, sz, verts, idx, uvSx, uvSy, uvOx, uvOy] = ...
    PsychOculusVRCore('GetUndistortionParameters', oculusPtr, 0, width, height, fovPort);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `oculusPtr` | Oculus 장치 핸들 | 필수 |
| `eye` | 눈 인덱스 (`0`=왼쪽 눈, `1`=오른쪽 눈) | 필수 |
| `inputWidth`, `inputHeight` | 입력 이미지 버퍼의 너비·높이(픽셀) | 선택 |
| `fov` | 시선 기준 시야각 `[leftdeg, rightdeg, updeg, downdeg]`(도 단위) | 마지막 `GetFovTextureSize` 설정값 |
| 17개 출력값 *(반환)* | 버퍼·뷰포트 크기, `pptax/y`(탄젠트당 픽셀), `hmdShiftx/y/z`(머리→눈 오프셋), `meshVertices`/`meshIndices`(0-기반 보정 메시), `uvScale`/`uvOffset` | — |

## 주의할 점

- 보통 `Psychtoolbox` 내부 왜곡 보정 파이프라인에서 사용하며, `meshVertices`의 각 열은 정점 하나와 그 속성들을 담습니다(세부 형식은 Oculus SDK 매뉴얼 참고).
- `viewPx`, `viewPy`는 현재 드라이버 설계에서 항상 `0`이며 `viewPw`, `viewPh`는 입력 버퍼 크기와 동일합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychOculusVRCore-GetUndistortionParameters](https://psychtoolbox.org/docs/PsychOculusVRCore-GetUndistortionParameters) · 확인: 2026-12-24 · 관련: [PsychOculusVRCore](PsychOculusVRCore.md), [PsychOculusVRCore('GetFovTextureSize')](PsychOculusVRCore-GetFovTextureSize.md)</sub>
