# VRHMDDemo1 — VR 헤드셋 3D 스테레오 표시 데모

> 📘 원문 번역본: [VRHMDDemo1 — 원문 충실 번역](../../docs-full-ko/PsychDemos/VRHMDDemo1.md)

`PsychVRHMD` 드라이버와 MOGL OpenGL로 VR 헤드셋에 헤드 트래킹 기반 3D 스테레오 장면("Happy teapot land")을 표시하는 데모입니다. 아무 키나 누르면 종료하며 프레임별 GPU 처리 시간 차트를 출력합니다.

## 자주 쓰는 예시

```matlab
VRHMDDemo1;               % 기본 설정(4x MSAA, 분수 효과 포함)으로 3D VR 실행
VRHMDDemo1(0, 0, 1);      % 안티앨리어싱·분수를 끄고 체커보드 텍스처로 실행
VRHMDDemo1(4, 1, 0, 0, 1); % 온스크린 창에도 VR 콘텐츠를 함께 표시(debugView)
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `multiSample` | 멀티샘플 안티앨리어싱 수준(`0`이 아니면 화질 향상, GPU 부하 증가) | `4` |
| `fountain` | `1`로 설정하면 주전자 주둥이에서 입자 분수 표시(GPU 부하 증가) | `1` |
| `checkerboard` | `1`로 설정하면 일반 주전자 대신 체커보드 Texture 표시 | `0` |
| `gpumeasure` | `1`로 설정하면 `Screen` 내장 기능으로 VR 후처리 GPU 시간 측정 | `0` |
| `debugView` | `1`로 설정하면 VR 영상을 Psychtoolbox 온스크린 창에도 표시(성능 저하 가능) | `0` |
| `doSeparateEyeRender` | `1`: 눈별 렌더 패스마다 카메라 행렬 개별 조회, `0`: 양눈 동시 행렬 조회 | 하위 HMD 드라이버 권고값(현대 시스템 `0`) |

## 주의할 점

- `gpumeasure = 1`은 `Screen('BeginOpenGL')`~`Screen('EndOpenGL')` 사이의 3D 렌더링 시간을 제외한 후처리 GPU 시간만 측정하며, SteamVR OpenXR 등 일부 런타임에서는 자체 측정 기능과 충돌해 OpenGL 오류가 쏟아질 수 있습니다. 종료 시 GPU 타이밍 차트는 macOS에서 부정확할 수 있습니다.
- 마우스 이동으로 전역 카메라를 상하·좌우 이동하고, 왼쪽 버튼을 누른 채 상하 이동하면 전후 이동, 가운데·오른쪽 버튼을 누른 채 좌우 이동하면 시선 방향(heading)을 바꿉니다.
- 구형 Oculus Rift DK1/DK2(v0.5 런타임) 외의 현대 VR 런타임은 `doSeparateEyeRender = 1`을 의미 있게 지원하지 않으므로 기본값(`0`)을 유지합니다. 파일 위치는 `Psychtoolbox/PsychDemos/OpenGL4MatlabDemos/VRHMDDemo1.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/VRHMDDemo1](https://psychtoolbox.org/docs/VRHMDDemo1) · 확인: 2026-12-26 · 관련: [VRHMDDemo](VRHMDDemo.md), [PsychVRHMD](../PsychHardware/PsychVRToolbox/PsychVRHMD.md), [BeginOpenGL](../Screen/BeginOpenGL.md), [EndOpenGL](../Screen/EndOpenGL.md)</sub>
