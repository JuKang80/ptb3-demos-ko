# DatapixxGPUDitherpatternTest — Datapixx로 GPU 디더링 진단

- 원문: https://psychtoolbox.org/docs/DatapixxGPUDitherpatternTest
- 확인 날짜: 2026-12-25
- 번역 범위: 핵심 발췌·설명 재구성

```matlab
DatapixxGPUDitherpatternTest([fullscreen=1][, useVulkan=0])
```

Datapixx·ViewPixx·Propixx 같은 VPixx 장치나 Bits# 같은 CRS 장치를 이용해 GPU 디더링을 저수준으로 진단하는 테스트예요. 원래 Bits+는 해당하지 않아요.

회색조 256단계를 차례로 출력하고 Datapixx 등의 스캔라인 읽어오기(readback)로 GPU가 실제로 무엇을 출력하는지 확인해요. 결과를 그래프로 그리고 맨 위 출력 스캔라인의 처음 10픽셀을 인쇄해요. 일반 테스트 스크립트 BitsPlusIdentityClutTest.m이 디더링 문제를 보고하고 자동으로 고치지 못할 때, 저수준 진단을 돕기 위한 것이에요.

- `fullscreen` — 기본값 1이면 전체 화면 창을 써요. 0이면 화면 맨 위의 창 모드 창을 써서 컴포지터 간섭 가능성도 진단해요.
- `useVulkan` — 기본값은 0이에요. 1로 설정하면 표준 OpenGL 백엔드 대신 Vulkan 표시 백엔드를 써요.
