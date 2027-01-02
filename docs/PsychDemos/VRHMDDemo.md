# VRHMDDemo — VR HMD 기본 설정 데모

> 📘 원문 번역본: [VRHMDDemo — 원문 충실 번역](../../docs-full-ko/PsychDemos/VRHMDDemo.md)

Oculus Rift DK2 같은 VR HMD를 모노 또는 스테레오 디스플레이로 여는 최소 구성 데모입니다. 정적 2D 테스트 이미지나 스테레오 이미지 쌍을 키 입력이 있을 때까지 표시합니다.

## 자주 쓰는 예시

```matlab
VRHMDDemo;             % 첫 연결 HMD를 기본 스테레오 모드로 실행
VRHMDDemo(0, 1);       % 모노 모드에서 체커보드 테스트 패턴 표시
VRHMDDemo(1, 0, 0, 1); % 두 번째 HMD(deviceindex = 1)를 스테레오 모드로 실행
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `stereoscopic` | 출력 모드(`1`: 스테레오 디스플레이, `0`: 모노 디스플레이) | `1` |
| `checkerboard` | `1`로 설정하면 일반 테스트 이미지 대신 체커보드 패턴 표시 | `0` |
| `withGazeTracking` | `0`이 아니면 시선 추적 지원 HMD의 기본 시선 추적 테스트 활성화 | `0` |
| `deviceindex` | 사용할 VR HMD 장치 인덱스 | `0` (첫 연결 HMD) |

## 주의할 점

- `withGazeTracking` 기능은 v3.0.19.1 기준 공식 Psychtoolbox 릴리스에서 사용할 수 없으며, 실험적 API이므로 하위 호환되지 않는 변경이 발생할 수 있습니다.
- 코드 한 줄 수준으로 첫 연결 HMD를 초기화하는 가장 단순한 예제이므로, 3D 스테레오 헤드 트래킹은 `VRHMDDemo1`을 참고합니다.
- 파일 위치는 `Psychtoolbox/PsychDemos/VRHMDDemo.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/VRHMDDemo](https://psychtoolbox.org/docs/VRHMDDemo) · 확인: 2026-12-26 · 관련: [VRHMDDemo1](VRHMDDemo1.md), [PsychVRHMD](../PsychHardware/PsychVRToolbox/PsychVRHMD.md), [PsychImaging](../PsychImaging.md)</sub>
