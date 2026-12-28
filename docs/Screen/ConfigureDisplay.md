# Screen('ConfigureDisplay') — 개별 디스플레이 출력 설정 조회·변경

> 📘 원문 번역본: [Screen('ConfigureDisplay') — 원문 충실 번역](../../docs-full-ko/Screen/ConfigureDisplay.md)

가상 화면 `screenNumber`에 연결된 개별 디스플레이 출력 `outputId`의 밝기, 디더링, 주사율, 스캔아웃 등의 설정을 조회하거나 변경합니다.

## 자주 쓰는 예시

```matlab
oldScan = Screen('ConfigureDisplay', 'Scanout', screenNumber, outputId); % Linux 전용 스캔아웃 조회
Screen('ConfigureDisplay', 'Dithering', screenNumber, 0);                % 디더링 비활성화 (AMD)
actualHz = Screen('ConfigureDisplay', 'FineGrainedSwitchRefreshRate', screenNumber, outputId, requestedHz);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `setting` | 조회·변경할 설정 모드 문자열 (아래 주요 모드 참고) | 생략 불가 |
| `screenNumber` | 대상 가상 화면 번호 | 생략 불가 |
| `outputId` | 개별 디스플레이 출력 ID (`'Dithering'`, `'RequestMinimumOutputPrecision'` 등 일부 모드는 별도 인자 사용) | 모드별 상이 |
| `newwidth`, `newheight`, `newHz`, `newX`, `newY` | `'Scanout'` 모드에서 설정할 해상도, 공칭 주사율, 패닝 좌표 | 현재 설정 조회 |

주요 `setting` 모드:
- `'Brightness'` / `'AutoBrightnessMode'`: 밝기(`0.0`~`1.0`) 또는 자동 밝기 조회·설정 (값 생략 시 미지원 환경은 `-1` 반환)
- `'NumberOutputs'`: `screenNumber`에 연결된 활성 개별 출력 개수 반환
- `'Capture'` / `'Release'`: 디스플레이 출력 독점 점유 및 해제 (미지원 환경에서는 무동작)
- `'Dithering'`: `Screen('ConfigureDisplay', 'Dithering', screenNumber, ditherEnable)` — `0` 비활성화, 비0 재활성화 또는 레지스터 직접 설정
- `'RequestMinimumOutputPrecision'`: `Screen('ConfigureDisplay', 'RequestMinimumOutputPrecision', screenNumber, minBpc)` — 최소 출력 비트 깊이 요청 (보장 없음)
- `'FineGrainedSwitchRefreshRate'`: 1 Hz 미만 단위의 미세 주사율 즉시 전환 (`help VRRSupport` 참고)
- `'ResetX11ScreenResources'`: X11 화면 리소스 재조회 (기본은 XWayland에서만 실행, `outputId = 1` 일반 환경 실행, `2` 전체 재탐지)
- `'Scanout'`: 해상도·주사율·패닝 조회·변경 및 `displayWidthMM`, `displayHeightMM`, `name`, `outputHandle` 반환

## 주의할 점

- `'Capture'`와 `'Release'`는 전체 화면 온스크린 창을 열거나 닫을 때 자동 처리되므로 직접 호출하지 않습니다. 잘못 호출하면 화면과 GUI가 멈춰 MATLAB/Octave를 강제 종료해야 할 수 있습니다.
- `'AutoBrightnessMode'`는 현재 어느 환경에서도 동작하지 않으며, `'Brightness'`·`'AutoBrightnessMode'` 모두 미지원 시스템에서 값 설정을 시도하면 오류로 중단됩니다.
- 대부분 모드의 OS·하드웨어 제약이 큽니다. `'Dithering'`은 Linux·macOS의 AMD GPU 전용, `'RequestMinimumOutputPrecision'`·`'FineGrainedSwitchRefreshRate'`는 Linux/X11(미세 주사율은 FreeSync 지원 AMD GPU + DisplayPort, 주 출력 전체 덮기 권장), `'Scanout'`은 Linux 전용이며 `'ResetX11ScreenResources'`의 `outputId = 2`는 전면 재탐지로 위험합니다.

---
<sub>출처: [psychtoolbox.org/docs/Screen-ConfigureDisplay](https://psychtoolbox.org/docs/Screen-ConfigureDisplay) · 확인: 2026-12-24 · 관련: [Resolutions](Resolutions.md), [Resolution](Resolution.md)</sub>
