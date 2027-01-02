# PsychOpenXR('SetupRenderingParameters') — OpenXR 렌더링 파라미터 설정

OpenXR 장치 속성을 조회하고 `PsychImaging`으로 온스크린 창을 열기 전에 내부 렌더링 파라미터(작업 모드, 시야각, 해상도 비율 등)를 구성하는 명령입니다.

## 자주 쓰는 예시

```matlab
PsychOpenXR('SetupRenderingParameters', hmd, 'Tracked3DVR', '', 0, [], 1.0);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `hmd` | OpenXR 장치 핸들 | 필수 |
| `basicTask` | 기본 렌더링 작업 모드(`'Tracked3DVR'`, `'3DVR'`, `'Stereoscopic'`, `'Monoscopic'` 등) | `'Tracked3DVR'` |
| `basicRequirements` | 추가 요구 사항 키워드 문자열(예: `'PerEyeFOV'`) | `''` |
| `basicQuality` | 기본 품질 수준 값 | `0` |
| `fov` | 도 단위 시야각 `[leftdeg, rightdeg, updeg, downdeg]` | 런타임 권장 기본값 |
| `pixelsPerDisplay` | 왜곡 중심 기준 렌더 타깃 대비 디스플레이 픽셀 비율(낮추면 성능 향상) | `1` |

## 주의할 점

- 표준 OpenXR 1.0 백엔드의 3D 모드(`'3DVR'`, `'Tracked3DVR'`)에서는 드라이버가 원근 정확한 최적 시야각을 자동 선택하므로 `fov` 인자가 무시됩니다.
- 2D 모드(`'Monoscopic'`, `'Stereoscopic'`)에서는 `fov`로 2D 뷰 크기·위치를 계산하며, `'PerEyeFOV'` 키워드를 쓰면 종횡비 유지 대신 모든 시야각 파라미터를 직접 반영합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychOpenXR](https://psychtoolbox.org/docs/PsychOpenXR) · 확인: 2026-12-24 · 관련: [PsychOpenXR](PsychVRToolbox/PsychOpenXR.md), [PsychOpenXR('OpenWindowSetup')](PsychOpenXR-OpenWindowSetup.md), [PsychVRHMD('SetupRenderingParameters')](PsychVRHMD-SetupRenderingParameters.md)</sub>
