# PerceptualVBLSyncTest — VBL 동기화 육안 지각 테스트

> 📘 원문 번역본: [PerceptualVBLSyncTest — 원문 충실 번역](../../docs-full-ko/PsychTests/PerceptualVBLSyncTest.md)

`Screen('Flip')`과 `Screen('WaitBlanking')`이 모니터 VBL(vertical blanking)에 정상 동기화되는지 균일한 깜빡임과 티어링(tearing) 유무로 육안 확인하는 테스트 함수입니다.

## 자주 쓰는 예시

```matlab
PerceptualVBLSyncTest;                             % 최대 번호 화면에서 기본 VBL 동기화 확인
PerceptualVBLSyncTest([0 1], 0, 1, 1, 10, 0, 1);   % 듀얼 디스플레이 위상 동기화 육안 점검
PerceptualVBLSyncTest(max(Screen('Screens')), 0, 1, 1, 10, 1, 0, 1);  % Vulkan 백엔드로 테스트
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `screen` | 단일 화면 번호, 또는 듀얼 화면 벡터(예: `[0 1]`; `stereomode=10` 스테레오 출력 또는 multiflip 모드 2 듀얼 동기화 점검) | 가장 큰 번호의 화면 |
| `stereomode` | 스테레오 출력 모드 (`0`: 스테레오 미사용) | `0` |
| `fullscreen` | 전체 화면 제시 여부 (`1`: 전체 화면, `0`: 창 모드) | `1` |
| `doublebuffer` | 이중 버퍼링 사용 여부 (`0`이면 VBL 동기화 없이 티어링 현상을 의도적으로 재현) | `1` |
| `maxduration` | 최대 실행 시간(초; 중간에 키를 누르면 즉시 종료) | `10` |
| `vblSync` | `1`이면 VBL에 맞춰 버퍼 스왑, `0`이면 즉시 스왑(티어링 발생) | `1` |
| `testdualheadsync` | `0`이 아니고 `vblSync=0`일 때 화면 절반 높이에서 스왑해 듀얼 디스플레이 위상 일치 확인 | `0` |
| `useVulkan` | `1`이면 OpenGL 대신 Vulkan 디스플레이 백엔드 사용 | `0` |

## 주의할 점

- 정상 상태에서는 균열이나 이상 무늬 없이 균일하게 깜빡이는 회색 화면이 보입니다. 노란 가로선 무늬는 화면 맨 위쪽에 촘촘히 모여 있어야 정상이며, 화면 중간·아래쪽에 흩어지거나 깜빡임이 불균일하면 그래픽 드라이버 문제나 백그라운드 작업(바이러스 스캐너, Spotlight 색인 등)으로 인한 타이밍 오류를 의심합니다.
- 전체 화면 모드(`fullscreen = 1`)가 아니면 정상적인 VBL 버퍼 스왑 동기화를 기대할 수 없습니다.
- `testdualheadsync` 로직은 다중 디스플레이를 단일 X-Screen으로 묶은 Linux 환경 기준으로 설계되어 다른 OS·구성에서는 결과가 달라질 수 있습니다. 파일 위치는 `Psychtoolbox/PsychTests/PerceptualVBLSyncTest.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/PerceptualVBLSyncTest](https://psychtoolbox.org/docs/PerceptualVBLSyncTest) · 확인: 2026-12-25 · 관련: [Flip](../Screen/Flip.md), [WaitBlanking](../Screen/WaitBlanking.md), [VBLSyncTest](VBLSyncTest.md), [GraphicsDisplaySyncAcrossDualHeadsTest](GraphicsDisplaySyncAcrossDualHeadsTest.md)</sub>
