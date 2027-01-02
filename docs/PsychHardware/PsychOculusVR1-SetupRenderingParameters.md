# PsychOculusVR1('SetupRenderingParameters') — HMD 렌더링 파라미터 구성

Oculus SDK 1.x HMD의 속성을 조회하고, `PsychImaging`으로 온스크린 창을 열기 전에 작업 모드·시야각(FOV)·해상도 배율 등 내부 렌더링 파라미터를 설정합니다.

## 자주 쓰는 예시

```matlab
hmd = PsychOculusVR1('Open', 0);
PsychOculusVR1('SetupRenderingParameters', hmd, 'Tracked3DVR', 'Float16Display', 1, [], 1.0);
[bufferSize, imagingFlags, stereoMode] = PsychOculusVR1('GetClientRenderingParameters', hmd);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `hmd` | Oculus HMD 핸들 | 필수 |
| `basicTask` | 작업 모드 (`'Tracked3DVR'`, `'Stereoscopic'`, `'Monoscopic'`) | `'Tracked3DVR'` |
| `basicRequirements` | 요구사항 플래그 문자열 (`AutoSetupHMD`와 동일) | 없음 |
| `basicQuality` | 품질·연산량 수준 (`0` ~ `1`) | `0` |
| `fov` | 시선 기준 시야각 `[leftdeg, rightdeg, updeg, downdeg]`(도 단위) | HMD 런타임 권장값 |
| `pixelsPerDisplay` | 왜곡 중심 기준 렌더 타깃 픽셀 대비 디스플레이 픽셀 비율 | `1.0` |

## 주의할 점

- `fov`를 생략하면 현재 선택된 사용자 프로필에 맞는 런타임 권장 시야각을 자동 적용합니다.
- `pixelsPerDisplay`를 `1.0`보다 낮추면 화질은 감소하지만 GPU 부하를 줄여 프레임률을 높일 수 있습니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychOculusVR1](https://psychtoolbox.org/docs/PsychOculusVR1) · 확인: 2026-12-24 · 관련: [PsychOculusVR1](PsychVRToolbox/PsychOculusVR1.md), [PsychOculusVR1('AutoSetupHMD')](PsychOculusVR1-AutoSetupHMD.md), [PsychOculusVR1('GetClientRenderingParameters')](PsychOculusVR1-GetClientRenderingParameters.md)</sub>
