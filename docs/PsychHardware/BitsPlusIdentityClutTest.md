# BitsPlusIdentityClutTest — Bits+/Bits#·VPixx 신호 및 항등 LUT 검증 테스트

> 📘 원문 번역본: [BitsPlusIdentityClutTest — 원문 충실 번역](../../docs-full-ko/PsychHardware/BitsPlusIdentityClutTest.md)

GPU 프레임버퍼에서 CRS Bits+/Bits#(T-Lock) 또는 VPixx DataPixx/ViewPixx/ProPixx(PSYNC)로 신호가 디더링이나 감마 왜곡 없이 정확히 전달되는지 진단하는 테스트 함수입니다.

## 자주 쓰는 예시

```matlab
BitsPlusIdentityClutTest;                    % 보조 화면에서 CRS Mono++ 신호 전송 테스트
BitsPlusIdentityClutTest([], 1);             % VPixx DataPixx/ViewPixx M16 모드 테스트
BitsPlusIdentityClutTest([], 0, [], 1);      % 구형 Bits++ / L48 CLUT 모드 전용 테스트
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `whichScreen` | 테스트할 디스플레이 화면 번호 | `max` (보조 화면) |
| `usedpixx` | `1`이면 VPixx(DataPixx/ViewPixx/ProPixx) 장치 대상 테스트 | `0` (CRS 장치) |
| `winrect` | 테스트 창 위치·크기 사각형 | `[]` (전체 화면) |
| `useclutmodeonly` | `1`이면 Mono++/M16 대신 Bits++/L48 CLUT 모드로 제한 테스트 | `0` |
| `useVulkan` | `1`이면 OpenGL 대신 Vulkan 디스플레이 백엔드 사용 | `0` |

## 주의할 점

- 먼저 `BitsPlusImagingPipelineTest`를 통과시킨 뒤 실행합니다. 화면의 시각 출력이 파란 안내 문구와 일치하지 않으면 `Space` 키로 대체 항등 LUT를 순환해 보고, 정상 동작하는 설정을 찾으면 `s` 키로 저장합니다.
- 상단 T-Lock 줄이 불규칙하게 깜빡이거나 애니메이션이 뚝뚝 끊기고 색 얼룩이 보이면 GPU·OS의 공간/시간 디더링이 DVI 스트림을 오염시키는 증상입니다.
- `ESC` 키로 종료하며, 테스트가 묻는 성공/실패 피드백은 이후 세션의 자동 LUT 선택에 반영됩니다.

---
<sub>출처: [psychtoolbox.org/docs/BitsPlusIdentityClutTest](https://psychtoolbox.org/docs/BitsPlusIdentityClutTest) · 확인: 2026-12-24 · 관련: [BitsPlusImagingPipelineTest](BitsPlusImagingPipelineTest.md), [BitsPlusCSFDemo](BitsPlusCSFDemo.md), [Datapixx](Datapixx.md), [BitsPlusPlus](../PsychGLImageProcessing/BitsPlusPlus.md)</sub>
