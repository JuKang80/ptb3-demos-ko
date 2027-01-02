# VideoDelayLoopMiniDemo — 지연 시각 피드백 데모

> 📘 원문 번역본: [VideoDelayLoopMiniDemo — 원문 충실 번역](../../docs-full-ko/PsychDemos/VideoDelayLoopMiniDemo.md)

`PsychVideoDelayLoop` 함수로 카메라 영상을 지정한 프레임 수만큼 지연시켜 디스플레이에 되돌려 주는 시각 피드백 최소 데모입니다. 초기 보정 후 지정한 시간 동안 피드백을 제공하고 종료합니다.

## 자주 쓰는 예시

```matlab
VideoDelayLoopMiniDemo;             % 최소 지연(0프레임), 30초 동안 실행
VideoDelayLoopMiniDemo(5, 60);      % 5프레임 지연으로 60초 동안 실행
VideoDelayLoopMiniDemo(0, 30, [], 1); % Basler A602f FireWire 카메라 설정 사용
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `delayframes` | 요청할 피드백 지연 프레임 수(`0`: 카메라+디스플레이 최소 지연) | `0` |
| `duration` | 시각 피드백 실행 시간(초) | `30` |
| `roi` | 캡처할 카메라 관심 영역(`[left top right bottom]`) | `[]` (기본 영역) |
| `firewireBasler` | `1`로 설정하면 Basler A602f IIDC-1394 FireWire 카메라에 맞춰 조정 | `0` |

## 주의할 점

- 이 루틴은 원래 GNU/Linux 환경용으로 개발·최적화되어 macOS 등 다른 운영체제에서는 기능·유연성·성능이 제한됩니다.
- 내장 iSight 같은 일반 USB 카메라는 고유 지연이 매우 높아 정밀한 저지연 피드백에 부적합하므로, 초저지연 피드백이 필요하면 IIDC FireWire 카메라와 Linux 조합을 사용합니다.
- 개념 증명(proof-of-concept) 데모이므로 실제 실험에 적용하기 전 지연과 안정성을 충분히 검증해야 합니다. 파일 위치는 `Psychtoolbox/PsychDemos/VideoDelayLoopMiniDemo.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/VideoDelayLoopMiniDemo](https://psychtoolbox.org/docs/VideoDelayLoopMiniDemo) · 확인: 2026-12-26 · 관련: [VideoCaptureDemo](VideoCaptureDemo.md), [OpenVideoCapture](../Screen/OpenVideoCapture.md)</sub>
