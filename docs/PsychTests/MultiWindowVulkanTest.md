# MultiWindowVulkanTest — Vulkan 다중 창·다중 디스플레이 테스트

> 📘 원문 번역본: [MultiWindowVulkanTest — 원문 충실 번역](../../docs-full-ko/PsychTests/MultiWindowVulkanTest.md)

Linux/X11 환경에서 Vulkan 백엔드의 전체 화면 독점 직접 디스플레이(direct display) 모드가 다중 창·다중 디스플레이 구성에서 정상 동작하는지 확인하는 회귀 테스트 함수입니다.

## 자주 쓰는 예시

```matlab
MultiWindowVulkanTest;                     % 감지된 모든 출력을 대상으로 Vulkan 전체 화면 테스트
MultiWindowVulkanTest(2, 1);               % 최대 2개 출력을 열고 창을 역순으로 닫아 검증
MultiWindowVulkanTest(2, 0, max(Screen('Screens')));  % 대상 화면 번호를 명시해 실행
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `nmax` | 동시에 열어 테스트할 최대 출력(디스플레이) 수 | `inf` (가능한 모든 출력) |
| `reverse` | `1`이면 열린 전체 화면 창을 역순으로 닫으며 회귀 동작 확인 | `0` (순방향으로 닫기) |
| `screenId` | 테스트 기준으로 사용할 디스플레이 화면 번호 | 가장 큰 번호의 화면 |

## 주의할 점

- Linux/X11의 RandR 출력 임대(output leasing) 버그 진단 및 회귀 검증용 테스트로, AMD GPU에 `amdvlk` 드라이버가 설치된 환경이 필요합니다. `radv`나 Intel·Adreno 등 다른 GPU에서는 별도 프로세스로 여러 인스턴스를 실행해 테스트해야 합니다.
- 전체 화면 창들이 열린 상태에서 아무 키나 누르면 모든 창을 닫고 테스트를 종료합니다.
- 파일 위치는 `Psychtoolbox/PsychTests/MultiWindowVulkanTest.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/MultiWindowVulkanTest](https://psychtoolbox.org/docs/MultiWindowVulkanTest) · 확인: 2026-12-25 · 관련: [PsychVulkan](../PsychGLImageProcessing/PsychVulkan.md), [PerceptualVBLSyncTest](PerceptualVBLSyncTest.md), [MultiWindowLockStepTest](MultiWindowLockStepTest.md)</sub>
