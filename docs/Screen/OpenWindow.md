# Screen('OpenWindow') — 온스크린 창 열기

> 📘 원문 번역본: [Screen('OpenWindow') — 원문 충실 번역](../../docs-full-ko/Screen/OpenWindow.md)

지정한 화면에 시각 자극을 제시할 온스크린 창을 열고 창 핸들 `windowPtr`과 로컬 좌표 사각형 `rect`를 반환합니다.

## 자주 쓰는 예시

```matlab
screenNumber = max(Screen('Screens'));
[window, windowRect] = Screen('OpenWindow', screenNumber, [128 128 128]);       % 회색 전체 화면 창 열기
[window, windowRect] = Screen('OpenWindow', screenNumber, 0, [0 0 800 600]);    % 디버깅용 800x600 창 모드
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `windowPtrOrScreenNumber` | 창을 열 화면 번호 또는 기존 창 포인터 (`0`은 메뉴 막대가 있는 메인 화면) | 생략 불가 |
| `color` | 창을 채울 초기 배경색 (스칼라, `[r g b]` 또는 `[r g b a]`) | 흰색 (`white`) |
| `rect` | 화면 좌표계 기준 창 영역 `[left top right bottom]` (최소 1픽셀 이상) | 전체 화면 |
| `pixelSize` | 픽셀당 색 깊이(비트 단위, 직접 지정 비권장) | 현재 시스템 깊이 유지 |
| `numberOfBuffers` | 버퍼 개수 (`2` 외 값은 PTB 개발·디버깅 전용) | `2` |
| `stereomode` | 스테레오 표시 모드 (`0`: 단안, `1`: 쿼드 버퍼, `2`~`3`: 프레임 더블링, `4`~`5`: 분할 화면, `6`~`9`: 애너글리프, `10`: 다중 창, `11`: 프레임 순차, `12`: 분리 스트림/VR) | `0` (단안) |
| `multisample` | `0`보다 크면 하드웨어 안티앨리어싱 활성화 (하드웨어 최대치 초과 시 자동 제한) | `0` (꺼짐) |
| `imagingmode` | 내부 영상 처리 파이프라인 활성화 플래그 (`PsychImaging` 사용 권장) | 꺼짐 |
| `specialFlags` | 특수 창 동작 플래그 합 (`kPsychGUIWindow`, `kPsychGUIWindowWMPositioned`, `kPsychExternalDisplayMethod`, `kPsychDontUseFlipperThread`) | `0` |
| `clientRect` | 실제 프레임버퍼와 다른 가상 그리기 영역 크기 지정 (패널 피팅 활성화) | 실제 창 크기와 동일 |
| `fbOverrideRect` | 이미징 파이프라인 내부 처리용 프레임버퍼 크기 재정의 (VR 등 특수 출력용) | 실제 프레임버퍼 크기 |
| `vrrParams` | 가변 주사율(VRR) 세밀 타이밍 설정 (`0`: 고정 주사율, `1`~`3` 또는 `[mode, styleHint, minDuration, maxDuration]`) | `[]` (고정 주사율) |

## 주의할 점

- `rect`로 일반 창을 여는 모드는 디버깅에 편리하지만 그리기 성능, 자극 시작 시점 타이밍, 타임스탬프 정확도가 떨어지므로 본 실험에서는 전체 화면을 사용합니다.
- 창을 열고 닫는 데 보통 1~3초(드라이버가 불안정하면 최대 15초)가 걸립니다. 시행마다 여닫지 말고 실험 시작 시 한 번만 엽니다.
- `pixelSize`는 시스템에 맡기고 `numberOfBuffers`는 `2` 외의 값을 쓰지 않습니다. `vrrParams`의 `0`이 아닌 모드는 일부 Linux 하드웨어에서만 지원하며 미지원 환경에서는 즉시 중단됩니다.

---
<sub>출처: [psychtoolbox.org/docs/Screen-OpenWindow](https://psychtoolbox.org/docs/Screen-OpenWindow) · 확인: 2026-12-22 · 관련: [OpenOffscreenWindow](OpenOffscreenWindow.md), [SelectStereoDrawBuffer](SelectStereoDrawBuffer.md), [PanelFitter](PanelFitter.md), [Flip](Flip.md), [Close](Close.md), [CloseAll](CloseAll.md)</sub>
