# gpuclockctrl — Linux용 GPU 클록 제어 도구 사본

64비트 Intel Linux용으로 컴파일된 `gpuclockctrl` 바이너리로, FeralInteractive의 `gamemode` 패키지(Ubuntu PPA v1.3.1 등)에 누락된 GPU 클록 제어 도구를 보완하기 위해 제공됩니다.

## 자주 쓰는 예시

```matlab
% Linux 환경 설정 시 PsychLinuxConfiguration이 필요하면 자동 설치
PsychLinuxConfiguration;
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(시스템 유틸리티 바이너리)* | `PsychLinuxConfiguration`이 적합한 환경에서 자동 설치·활용 | — |

## 주의할 점

- NVIDIA와 AMD 그래픽 환경에서 최소 Ubuntu 18.04 LTS 및 19.04 기준으로 동작이 확인되었습니다.
- Ubuntu PPA 패키지가 정상화된 최신 Linux 배포판에서는 시스템 패키지와 중복 설치 여부를 확인합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychContributed](https://psychtoolbox.org/docs/PsychContributed) · 확인: 2026-12-26 · 관련: [PsychContributed](PsychContributed.md), [ATIRadeonperf](ATIRadeonperf.md)</sub>
