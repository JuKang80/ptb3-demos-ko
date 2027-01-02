# PsychOpenHMDVRCore('GetFovTextureSize') — 눈별 권장 렌더버퍼 크기 조회

지정한 눈의 광학 해상도 밀도와 시야각(FOV)에 맞는 클라이언트 렌더버퍼의 최소 권장 픽셀 크기와 적용 시야각을 반환합니다.

## 자주 쓰는 예시

```matlab
[width, height, fovPort] = PsychOpenHMDVRCore('GetFovTextureSize', openhmdPtr, 0, metersPerTanAngle);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `openhmdPtr` | OpenHMD 장치 핸들 | 필수 |
| `eye` | 눈 인덱스 (`0`=왼쪽 눈, `1`=오른쪽 눈) | 필수 |
| `metersPerTanAngleAtCenter` | 광학 중심 기준 라디안 탄젠트 각도당 미터 (`>1` 배율 적용 시 고품질·저성능, `<1` 시 저품질·고성능) | 필수 |
| `fov` | 시선 기준 시야각 `[leftdeg, rightdeg, updeg, downdeg]`(도 단위) | OpenHMD 런타임 권장값 |
| `width`, `height`, `fovPort` *(반환)* | 프레임버퍼 최소 권장 너비·높이(픽셀) / 최종 적용 시야각(도 단위) | — |

## 주의할 점

- 반환된 `width`, `height`, `fovPort`는 이어지는 `GetUndistortionParameters` 호출의 입력으로 전달합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychOpenHMDVRCore-GetFovTextureSize](https://psychtoolbox.org/docs/PsychOpenHMDVRCore-GetFovTextureSize) · 확인: 2026-12-24 · 관련: [PsychOpenHMDVRCore](PsychOpenHMDVRCore.md), [PsychOpenHMDVRCore('GetUndistortionParameters')](PsychOpenHMDVRCore-GetUndistortionParameters.md)</sub>
