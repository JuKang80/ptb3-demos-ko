# DatapixxGPUDitherpatternTest — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/DatapixxGPUDitherpatternTest
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [DatapixxGPUDitherpatternTest — VPixx·Bits# 기반 GPU 디더링 저수준 진단](../../docs/PsychTests/DatapixxGPUDitherpatternTest.md)

---

##### > Psychtoolbox > PsychTests

```matlab
DatapixxGPUDitherpatternTest([fullscreen=1][, useVulkan=0])
```

Datapixx/ViewPixx/Propixx 같은 VPixx 장치나 Bits# 같은 CRS 장치(단, 구형 오리지널 Bits+는 *제외*)를 통해 GPU 디더링(dithering)을 저수준으로 진단합니다.

256개의 모든 회색조(grayscale) 수준을 순차적으로 거치며 Datapixx 등의 스캔라인 읽기(scanline readback) 기능을 사용해 GPU가 실제로 무엇을 출력하는지 확인합니다. 그 결과를 그래프로 그리고 최상단 출력 스캔라인의 첫 10개 픽셀을 출력합니다.

이 스크립트는 일반 테스트 스크립트인 `BitsPlusIdentityClutTest.m`이 디더링 문제를 보고하고 문제를 자동으로 수정하지 못할 때, GPU 디더링 버그를 저수준에서 진단하는 데 도움을 주기 위해 만들어졌습니다.

- `'fullscreen'`: 전체 화면 윈도우를 위한 기본값 `1`입니다. `0`으로 설정하면 화면 상단에 창 모드 윈도우를 사용하여 컴포지터(compositor) 간섭 가능성도 함께 진단합니다.
- `'useVulkan'`: 기본값은 `0`입니다. `1`로 설정하면 표준 OpenGL 백엔드 대신 Vulkan 디스플레이 백엔드를 사용합니다.

---

- 원문 파일 경로: `Psychtoolbox/PsychTests/DatapixxGPUDitherpatternTest.m`
