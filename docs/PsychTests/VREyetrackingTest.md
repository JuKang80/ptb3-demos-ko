# VREyetrackingTest — VR HMD 시선 추적 테스트

- 원문: https://psychtoolbox.org/docs/VREyetrackingTest
- 확인 날짜: 2026-12-25
- 번역 범위: 핵심 발췌·설명 재구성

```matlab
VREyetrackingTest([stereoscopic=0][, render3D=0][, testEye=0][, modulateBackgroundBrightness=0][, text])
```

PsychVRHMD가 지원하는 방식으로 VR HMD의 시선 추적을 테스트해요. HTC Vive Pro Eye 양안 시선 추적기로 테스트했다고 적혀 있어요.

- `stereoscopic` — 1로 설정하면 HMD를 입체 디스플레이로 구성해요. 기본값 0은 양쪽 눈이 같은 자극을 보는 단안 디스플레이로 구성해요.
- `render3D` — 1로 설정하면 드라이버가 제공하는 MODELVIEW와 PROJECTION 행렬을 이용해 원근 투영으로 대상을 OpenGL 3D 렌더링해요.
- `testEye` — 테스트하고 더 그려 볼 시선 출처 눈이에요. 기본값은 0이에요. 양안 설정에서 왼쪽 눈이나 단안 설정에서 단안 눈은 1, 양안 설정에서 오른쪽 눈은 2, 양안 설정에서 사이클롭스 눈은 3을 골라요.
- `modulateBackgroundBrightness` — 0보다 크게 설정하면 시간이 지나며 배경 밝기를 바꿔, 시선 추적에 영향을 주는지와 적합한 시선 추적기에서 측정·보고된 동공 지름과 상관하는지 봐요.
- `text` — 화면에 표시할 수 있는 선택적 텍스트 문자열이에요.
