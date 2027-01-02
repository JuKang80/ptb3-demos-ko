# VREyetrackingTest — VR HMD 시선 추적 테스트

> 📘 원문 번역본: [VREyetrackingTest — 원문 충실 번역](../../docs-full-ko/PsychTests/VREyetrackingTest.md)

`PsychVRHMD` 인터페이스로 VR HMD 내장 시선 추적기(예: HTC Vive Pro Eye)의 시선 좌표·동공 지름 보고 기능을 테스트하는 함수입니다.

## 자주 쓰는 예시

```matlab
VREyetrackingTest;                       % 단안 2D 기본 시선 추적 테스트
VREyetrackingTest(1, 1, 3, 1, 'Focus');  % 입체 3D, 사이클롭스 눈, 배경 밝기 변조, 텍스트 표시
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `stereoscopic` | `1`이면 입체(양안) 디스플레이, `0`이면 단안 디스플레이 | `0` |
| `render3D` | `1`이면 드라이버 MODELVIEW·PROJECTION 행렬로 3D 원근 렌더링 | `0` |
| `testEye` | 강조 표시할 시선 눈 (`0`=기본, `1`=왼쪽/단안, `2`=오른쪽, `3`=사이클롭스) | `0` |
| `modulateBackgroundBrightness` | `0`보다 크면 배경 밝기를 시간에 따라 변조해 동공 지름 반응 확인 | `0` |
| `text` | 화면에 표시할 선택 문자열 | 없음 |

## 주의할 점

- 시선 추적을 지원하는 VR HMD와 호환 드라이버(HTC Vive Pro Eye 등에서 검증)가 연결·초기화돼 있어야 정상 동작합니다.
- `modulateBackgroundBrightness > 0`으로 설정하면 배경 휘도 변화에 따른 시선 추적 영향과 동공 지름 상관성을 함께 점검할 수 있습니다.

---
<sub>출처: [psychtoolbox.org/docs/VREyetrackingTest](https://psychtoolbox.org/docs/VREyetrackingTest) · 확인: 2026-12-25 · 관련: [PsychVRHMD](../PsychHardware/PsychVRToolbox/PsychVRHMD.md), [VRHMDDemo](../PsychDemos/VRHMDDemo.md)</sub>
