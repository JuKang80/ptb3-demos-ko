# VREyetrackingTest — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/VREyetrackingTest
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [VREyetrackingTest — VR HMD 시선 추적 테스트](../../docs/PsychTests/VREyetrackingTest.md)

---

##### > Psychtoolbox > PsychTests

```matlab
VREyetrackingTest([stereoscopic=0][, render3D=0][, testEye=0][, modulateBackgroundBrightness=0][, text])
```

`PsychVRHMD` 지원 메서드를 통한 VR HMD 내 시선 추적(eye gaze tracking) 테스트입니다.

HTC Vive Pro Eye 양안 아이트래커로 테스트되었습니다.

### 매개변수

- `'stereoscopic'`: `1`로 설정하면 HMD를 입체(stereoscopic) 디스플레이로 구성합니다. 기본값 `0`은 양쪽 눈에 동일한 자극이 보이는 단안(monoscopic) 디스플레이로 구성합니다.
- `'render3D'`: `1`로 설정하면 드라이버가 제공하는 `MODELVIEW` 및 `PROJECTION` 행렬을 사용하여 원근 투영(perspective projection) 기반의 OpenGL 3D 타깃 렌더링을 사용합니다.
- `'testEye'`: 추가로 테스트하고 플롯할 시선 추적 소스 눈을 지정합니다. 기본값은 `0`입니다. 양안 구성의 왼쪽 눈 또는 단안 구성의 단일 눈은 `1`, 양안 구성의 오른쪽 눈은 `2`, 양안 구성의 통합 눈(cyclops eye)은 `3`을 선택합니다.
- `'modulateBackgroundBrightness'`: `0`보다 크게 설정하면 시간에 따라 배경 밝기를 변화시켜 이것이 시선 추적에 영향을 미치는지, 그리고 지원하는 아이트래커의 경우 측정·보고되는 동공 지름과 상관관계를 보이는지 확인합니다.
- `'text'`: 화면에 표시할 수 있는 선택적 텍스트 문자열입니다.

---

- 원문 파일 경로: `Psychtoolbox/PsychTests/VREyetrackingTest.m`
