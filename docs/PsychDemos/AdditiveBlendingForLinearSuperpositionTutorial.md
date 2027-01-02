# AdditiveBlendingForLinearSuperpositionTutorial — 선형 중첩용 가산 블렌딩 튜토리얼

> 📘 원문 번역본: [AdditiveBlendingForLinearSuperpositionTutorial — 원문 충실 번역](../../docs-full-ko/PsychDemos/AdditiveBlendingForLinearSuperpositionTutorial.md)

부동소수점 Texture와 소스 가중 가산 Alpha 블렌딩을 결합해 두 격자 자극의 휘도를 수학적으로 정확하게 선형 중첩하고, 고정밀 출력 장치를 시험하는 튜토리얼입니다.

## 자주 쓰는 예시

```matlab
AdditiveBlendingForLinearSuperpositionTutorial;                             % 표준 8비트 프레임버퍼로 실행
AdditiveBlendingForLinearSuperpositionTutorial('Native10Bit');              % 네이티브 10비트 고정밀 출력 모드
AdditiveBlendingForLinearSuperpositionTutorial('Native16Bit', 1, 0, 0, 1);  % Linux AMD Vulkan 16비트 출력
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `outputdevice` | 출력 장치·정밀도 모드(`'None'`, `'NoneNoGamma'`, `'PseudoGray'`, `'Native10Bit'`, `'Native11Bit'`, `'Native16Bit'`, `'Native16BitFloat'`, `'VideoSwitcher'`, `'VideoSwitcherCalibrated'`, `'Attenuator'`, `'Mono++'`, `'Color++'`, `'M16'`, `'C48'`, `'DualPipeHDR'`) | `'None'` (표준 8비트) |
| `overlay` | `'Mono++'`·`'M16'` 모드에서 색 인덱스 오버레이 사용 여부(`1`: 사용, `0`: 미사용) | `1` |
| `colorclut` | CLUT 기반 색 보정·매핑 선택 값(`0`: 미사용, 0이 아닌 값: 코드 내 정의된 CLUT 선택) | `0` |
| `doGainCorrection` | 좌에서 우로 선형 증가하는 픽셀별 게인(비네팅) 보정 시연 여부(`1`: 사용) | `0` |
| `useVulkan` | 표준 OpenGL 대신 Vulkan 표시 백엔드 사용 여부(`1`: 사용) | `0` |

## 주의할 점

- 실행 중 위·아래 화살표로 두 번째 격자를 서브픽셀 이동, 좌·우 화살표로 대비 조절, 마우스로 이동 및 버튼으로 회전, `i`/`d` 키로 인코딩 감마를 바꿀 수 있으며, `ESC`를 누르면 수 초간 GPU 변환 속도 벤치마크를 수행한 뒤 종료합니다.
- GLSL 셰이더와 부동소수점 프레임버퍼(이미징 파이프라인)를 지원하는 GPU가 필요하며, 최신 GPU에서는 32비트 부동소수점(실효 23비트), 구형 GPU에서는 16비트 부동소수점(실효 11비트, 최종 감마 보정은 23비트)으로 계산합니다.
- Linux AMD GPU에서 `'Native16Bit'` 또는 `'Native16BitFloat'`를 쓰려면 `useVulkan`을 `1`로 설정해야 하며, 파일 위치는 `Psychtoolbox/PsychDemos/PsychTutorials/AdditiveBlendingForLinearSuperpositionTutorial.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/AdditiveBlendingForLinearSuperpositionTutorial](https://psychtoolbox.org/docs/AdditiveBlendingForLinearSuperpositionTutorial) · 확인: 2026-12-26 · 관련: [PsychImaging](../PsychImaging.md), [BlendFunction](../Screen/BlendFunction.md), [DrawTexture](../Screen/DrawTexture.md)</sub>
