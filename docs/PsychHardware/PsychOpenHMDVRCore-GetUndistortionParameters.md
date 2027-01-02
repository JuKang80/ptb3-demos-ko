# PsychOpenHMDVRCore('GetUndistortionParameters') — 광학 왜곡·색수차 보정 파라미터 조회

지정한 OpenHMD 장치와 눈의 렌즈 기하 왜곡 계수, 색수차 계수, 눈 오프셋 및 물리 화면 크기를 반환합니다.

## 자주 쓰는 예시

```matlab
[w, h, sx, sy, sz, abberation, distortion, scrnW, scrnH] = ...
    PsychOpenHMDVRCore('GetUndistortionParameters', openhmdPtr, 0, width, height, fovPort);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `openhmdPtr` | OpenHMD 장치 핸들 | 필수 |
| `eye` | 눈 인덱스 (`0`=왼쪽 눈, `1`=오른쪽 눈) | 필수 |
| `inputWidth`, `inputHeight` | 입력 이미지 버퍼의 너비·높이(픽셀) | 선택 |
| `fov` | 시선 기준 시야각 `[leftdeg, rightdeg, updeg, downdeg]`(도 단위) | 마지막 `GetFovTextureSize` 설정값 |
| 9개 출력값 *(반환)* | `[width, height]`, `hmdShiftx/y/z`(머리→눈 3D 오프셋), `abberation`(색수차 3요소), `distortion`(왜곡 4요소), `scrnHorSize`/`scrnVertSize`(화면 크기, m) | — |

## 주의할 점

- 반환된 `abberation`(색수차 보정 3요소)과 `distortion`(기하 왜곡 보정 4요소) 계수는 `GetCorrectionShaders`의 워프 셰이더 유니폼으로 전달해 렌즈 보정에 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychOpenHMDVRCore-GetUndistortionParameters](https://psychtoolbox.org/docs/PsychOpenHMDVRCore-GetUndistortionParameters) · 확인: 2026-12-24 · 관련: [PsychOpenHMDVRCore](PsychOpenHMDVRCore.md), [PsychOpenHMDVRCore('GetFovTextureSize')](PsychOpenHMDVRCore-GetFovTextureSize.md), [PsychOpenHMDVRCore('GetCorrectionShaders')](PsychOpenHMDVRCore-GetCorrectionShaders.md)</sub>
