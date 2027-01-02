# PsychVulkan — 특수 디스플레이 작업용 Vulkan API 인터페이스

> 📘 원문 번역본: [PsychVulkan — 원문 충실 번역](../../docs-full-ko/PsychGLImageProcessing/PsychVulkan.md)

Vulkan v1.1 이상을 지원하는 OS 및 그래픽 하드웨어에서 특수 디스플레이·연산 작업을 위해 Khronos Vulkan API 지원 여부를 확인하고 드라이버 디버그 설정을 제어합니다.

## 자주 쓰는 예시

```matlab
% 시스템의 Vulkan 디스플레이 API 지원 여부 확인
isSupported = PsychVulkan('Supported');
% 드라이버 디버그 출력 수준 설정 (0=무출력 ~ 4=디버그)
oldVerbosity = PsychVulkan('Verbosity', 3);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `cmd` | 하위 명령 (`'Supported'`, `'Verbosity'`, `'OverrideFlags'`) | 생략 불가 |
| `verbosity` | `'Verbosity'` 명령의 로그 출력 수준 (`0`: 무출력, `1`: 오류, `2`: 경고, `3`: 정보, `4+`: 디버그) | 현재 수준 조회 |
| `flags` | `'OverrideFlags'` 명령에서 내부 `PerformPostWindowOpenSetup` 디버깅·테스트용으로 덮어쓸 플래그 값 | 현재 설정 조회 |

## 주의할 점

- 일반 실험 스크립트에서는 이 함수를 직접 호출할 일이 거의 없으며, [PsychImaging](../PsychImaging.md)이 HDR 출력 등 필요한 시점에 내부적으로 호출합니다.
- 직접 호출하기 전에 `help PsychImaging`의 Vulkan 관련 항목을 먼저 확인하는 것이 좋습니다.
- `'Supported'`가 `1`을 반환해도 실제 고급 기능 동작 여부는 OS·GPU·드라이버 조합에 따라 달라집니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychVulkan](https://psychtoolbox.org/docs/PsychVulkan) · 확인: 2026-12-26 · 관련: [PsychHDR](PsychHDR.md), [PsychImaging](../PsychImaging.md), [MultiWindowVulkanTest](../PsychTests/MultiWindowVulkanTest.md)</sub>
