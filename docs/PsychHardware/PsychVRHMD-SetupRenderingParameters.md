# PsychVRHMD('SetupRenderingParameters') — HMD 렌더링 파라미터 설정

HMD 속성을 조회하고 `PsychImaging`으로 온스크린 창을 열기 전에 작업 모드, 요구 사항, 품질, 시야각 및 렌더 해상도 비율을 설정하는 명령입니다.

## 자주 쓰는 예시

```matlab
PsychVRHMD('SetupRenderingParameters', hmd, 'Tracked3DVR', '', 0, [], 1.0);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `hmd` | VR HMD 장치 핸들 | 필수 |
| `basicTask` | 기본 렌더링 작업 모드(`'Tracked3DVR'`, `'3DVR'`, `'Stereoscopic'`, `'Monoscopic'`) | `'Tracked3DVR'` |
| `basicRequirements` | 추가 요구 사항 키워드 문자열 | `''` |
| `basicQuality` | 기본 품질 수준 값 | `0` |
| `fov` | 시선 기준 도 단위 시야각 `[leftdeg, rightdeg, updeg, downdeg]` | HMD 런타임 권장값 |
| `pixelsPerDisplay` | 왜곡 중심 기준 렌더 타깃 대비 디스플레이 픽셀 비율(낮추면 성능 향상) | `1` |

## 주의할 점

- OpenXR 백엔드의 3D 모드 등 일부 드라이버에서는 `fov` 인자가 무시될 수 있으므로 세부 동작은 하위 드라이버(`PsychOpenXR('SetupRenderingParameters')` 등) 문서를 확인합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychVRHMD](https://psychtoolbox.org/docs/PsychVRHMD) · 확인: 2026-12-24 · 관련: [PsychVRHMD](PsychVRToolbox/PsychVRHMD.md), [PsychVRHMD('GetClientRenderingParameters')](PsychVRHMD-GetClientRenderingParameters.md), [PsychOpenXR('SetupRenderingParameters')](PsychOpenXR-SetupRenderingParameters.md)</sub>
