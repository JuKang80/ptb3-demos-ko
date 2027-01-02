# FlipTimingWithRTBoxPhotoDiodeTest — RTBox·포토다이오드 기반 Flip 타이밍 검증

> 📘 원문 번역본: [FlipTimingWithRTBoxPhotoDiodeTest — 원문 충실 번역](../../docs-full-ko/PsychTests/FlipTimingWithRTBoxPhotoDiodeTest.md)

다양한 CPU·GPU 부하와 동작 모드에서 시각 자극 시작 시점의 타이밍 정확도와 `Flip` 타임스탬프 정밀도를 외부 광학·트리거 측정 장치로 검증하는 벤치마크 함수입니다.

## 자주 쓰는 예시

```matlab
FlipTimingWithRTBoxPhotoDiodeTest;                        % 기본 설정 파일·8bpc OpenGL로 측정
FlipTimingWithRTBoxPhotoDiodeTest('', './results', 1);    % 결과 폴더 지정 및 Vulkan 백엔드 사용
FlipTimingWithRTBoxPhotoDiodeTest('myconfig.mat', '', 0, 10, 0);  % 사용자 설정·10bpc 프레임버퍼 측정
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `configFile` | 벤치마크 설정 `.mat` 파일 경로(`conf` 구조체 포함) | `PsychTests/TestConfigurations/fliptimingdefaultconfig.mat` |
| `targetFolder` | 측정 결과 파일을 저장할 폴더 경로(쓰기 불가 시 홈 디렉터리 사용) | 쓰기 가능한 기본 경로 → 대체 경로 → 사용자 홈 디렉터리 |
| `usevulkan` | `1`이면 OpenGL 대신 Vulkan 표시 백엔드 사용(`help PsychVulkan` 참고) | `0` |
| `bpc` | 출력 프레임버퍼 색 정밀도(`8`: RGBA8, `10`: RGB10A2, `16`: RGBA16F 부동소수점) | `8` (모든 OS·GPU·디스플레이 보장) |
| `useXR` | `1`이면 `PsychVRHMD()`로 지원하는 VR/AR/MR/XR 디스플레이에서 타이밍 테스트 시도 | `0` |

## 주의할 점

- 실제 자극 시작 시점(ground truth) 측정을 위해 UCST RTBox 포토다이오드(`p`), VPixx DataPixx·ViewPixx·ProPixx(`d`), UBW32/Bitwhacker + VideoSwitcher(`b`), VideoSwitcher + RTBox/CRS Bits#(`v`), TTL 트리거 장치 + RTBox/Bits#(예: CRS-ColorCal2, `p`)를 지원합니다. 외부 장비 없는 모드(`n`)에서는 자극 시작 정확도만 테스트하고 타임스탬프는 간접 확인만 수행합니다.
- 설정 파일의 `conf` 구조체에는 `Stereo`, `Priority`(실시간 우선순위), `DWMEnabled`(`1`/`0`/`-1`), `SetForegroundWindow`(`1`/`0`/`-1`), `VBLTimestampingMode`, `CheckAsyncFlip`(`0`: 동기 Flip, `1`: 비동기 Flip, `2`: 폴링 비동기 Flip, `3`: `WaitUntilAsyncFlipCertain` 비동기 Flip)과 시행별 `waitFramesSched(i)`(대기 `ifi` 수), `loadjitter(i)`(최대 무작위 CPU 부하 지터), `gpuLoad(i)`(그릴 사각형 수)가 필요합니다.
- 외부 하드웨어와 실시간 `Priority` 설정을 함께 다루므로 실험 환경에 맞는 설정 파일을 준비한 뒤 실행합니다. 파일 위치는 `Psychtoolbox/PsychTests/FlipTimingWithRTBoxPhotoDiodeTest.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/FlipTimingWithRTBoxPhotoDiodeTest](https://psychtoolbox.org/docs/FlipTimingWithRTBoxPhotoDiodeTest) · 확인: 2026-12-25 · 관련: [Flip](../Screen/Flip.md), [Priority](../PsychBasic/Priority.md), [PsychRTBox](../PsychHardware/PsychRTBox.md), [PsychVulkan](../PsychGLImageProcessing/PsychVulkan.md), [PsychVRHMD](../PsychHardware/PsychVRToolbox/PsychVRHMD.md), [VBLSyncTest](VBLSyncTest.md)</sub>
