# VRInputStuffTest — VR 컨트롤러·햅틱·시선·손 추적 입력 기능 테스트

연결된 VR 컨트롤러, 햅틱 진동, 멀티스레딩 전환, OpenXR 참조 공간, 시선 추적 및 관절형 손 추적 기능을 종합적으로 점검하고 실시간 시각화하는 테스트 스크립트입니다.

## 자주 쓰는 예시

```matlab
VRInputStuffTest;                              % 기본 컨트롤러 입력 테스트
VRInputStuffTest(1, 0, 'DebugDisplay', 2, 1, 1);  % 햅틱·시선·손 추적까지 함께 테스트
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `withHapticFeedback` | `1`이면 컨트롤러 버튼(A/B, X/Y)으로 저·고주파 햅틱 진동 테스트 활성화 | `0` |
| `withMTStressTest` | `1`이면 단일·멀티스레딩 실시간 전환 스트레스 테스트 수행 | `0` |
| `specialReqs` | 드라이버에 전달할 추가 `basicRequirements` 문자열 | `'DebugDisplay'` |
| `refSpace` | OpenXR 참조 공간(`1`=머리 고정, `2`=로컬, `3`=스테이지; 비OpenXR 무시) | 드라이버 기본값 |
| `withGazeTracking` | 시선 추적 테스트(`0`=끔, `1`=2D 시선 위치, `2`=3D 시선 광선 시각화) | `0` |
| `withHandTracking` | `1`이면 관절형 손 추적 위치 시각화 테스트 활성화 | `0` |

## 주의할 점

- `withHapticFeedback=1`은 컨트롤러 배터리를 빠르게 소모하므로 필요할 때만 활성화합니다.
- 초기 열거 출력 후 키보드 키나 컨트롤러 Enter/Back 버튼을 누르면 실시간 3D 컨트롤러 자세·트리거·그립·썸스틱 시각화 단계로 전환됩니다.

---
<sub>출처: [psychtoolbox.org/docs/VRInputStuffTest](https://psychtoolbox.org/docs/VRInputStuffTest) · 확인: 2026-12-23 · 관련: [PsychVRToolbox](../PsychVRToolbox.md), [PsychVRHMD('GetInputState')](../PsychVRHMD-GetInputState.md), [PsychVRHMD('HapticPulse')](../PsychVRHMD-HapticPulse.md), [PsychVRHMD('PrepareRender')](../PsychVRHMD-PrepareRender.md)</sub>
