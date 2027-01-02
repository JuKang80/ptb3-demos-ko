# DatapixxGPUDitherpatternTest — VPixx·Bits# 기반 GPU 디더링 저수준 진단

> 📘 원문 번역본: [DatapixxGPUDitherpatternTest — 원문 충실 번역](../../docs-full-ko/PsychTests/DatapixxGPUDitherpatternTest.md)

VPixx 장치(Datapixx·ViewPixx·Propixx)나 CRS Bits#의 스캔라인 읽어오기(readback)로 256단계 회색조의 실제 GPU 출력 값을 검사해 GPU 디더링 버그를 저수준에서 진단하는 테스트 함수입니다.

## 자주 쓰는 예시

```matlab
DatapixxGPUDitherpatternTest;        % 전체 화면 OpenGL 백엔드로 GPU 디더링 진단
DatapixxGPUDitherpatternTest(0);     % 화면 상단 창 모드로 컴포지터 간섭 진단
DatapixxGPUDitherpatternTest(1, 1);  % Vulkan 표시 백엔드로 전체 화면 진단
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `fullscreen` | `1`이면 전체 화면 창 사용, `0`이면 화면 상단의 창 모드 창으로 컴포지터 간섭 가능성 함께 진단 | `1` |
| `useVulkan` | `1`이면 표준 OpenGL 대신 Vulkan 표시 백엔드 사용 | `0` |

## 주의할 점

- VPixx 계열 장치와 CRS Bits#만 지원하며 구형 CRS Bits+는 지원하지 않습니다.
- `BitsPlusIdentityClutTest`가 디더링 오류를 보고하고 자동으로 해결하지 못할 때 사용합니다. 실행하면 측정 결과를 그래프로 표시하고 최상단 스캔라인의 처음 10픽셀 값을 출력합니다. 파일 위치는 `Psychtoolbox/PsychTests/DatapixxGPUDitherpatternTest.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/DatapixxGPUDitherpatternTest](https://psychtoolbox.org/docs/DatapixxGPUDitherpatternTest) · 확인: 2026-12-25 · 관련: [BitsPlusIdentityClutTest](../PsychHardware/BitsPlusIdentityClutTest.md), [Datapixx](../PsychHardware/Datapixx.md), [PsychVulkan](../PsychGLImageProcessing/PsychVulkan.md)</sub>
