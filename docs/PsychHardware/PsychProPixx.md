# PsychProPixx — ProPixx 고속 표시 모드 드라이버 (실험적)

VPixx ProPixx 프로젝터의 480 Hz(4배속)·1440 Hz(12배속) 고속 표시 모드를 구동하고 서브프레임 대기열과 Flip 타임스탬프를 관리하는 실험적 프로토타입 드라이버입니다.

## 자주 쓰는 예시

```matlab
PsychProPixx('SetupFastDisplayMode', window, 4);
image = PsychProPixx('GetImageBuffer');
presenting = PsychProPixx('QueueImage', image);
samples = PsychProPixx('GetTimingSamples');
PsychProPixx('DisableFastDisplayMode', 1);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `subcommand` | `'SetupFastDisplayMode'`, `'GetImageBuffer'`, `'QueueImage'`, `'Flip'`, `'GetTimingSamples'`, `'DisableFastDisplayMode'` 중 하나 | 필수 |
| `varargin` | 선택한 하위 명령에 전달할 창 핸들, 배속(`4`/`12`), 이미지 버퍼, 목표 시각 등 추가 인자 | 명령별 기본값 |

## 주의할 점

- 실험적 프로토타입이므로 향후 Psychtoolbox 버전에서 예고 없이 호환성이 변경되거나 제거될 수 있어, 실험에 적용할 경우 함수 파일의 별도 사본을 보관하는 것이 안전합니다.
- 실제 사용 흐름은 `PropixxImageUndistortionThrowaway.m` 데모에서 확인할 수 있습니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychProPixx](https://psychtoolbox.org/docs/PsychProPixx) · 확인: 2026-12-23 · 관련: [PsychProPixx('SetupFastDisplayMode')](PsychProPixx-SetupFastDisplayMode.md), [PsychProPixx('GetImageBuffer')](PsychProPixx-GetImageBuffer.md), [PsychProPixx('QueueImage')](PsychProPixx-QueueImage.md), [PsychProPixx('Flip')](PsychProPixx-Flip.md), [PsychProPixx('GetTimingSamples')](PsychProPixx-GetTimingSamples.md), [PsychProPixx('DisableFastDisplayMode')](PsychProPixx-DisableFastDisplayMode.md)</sub>
