# Screen('Resolution') — 화면 해상도·주사율 조회 및 변경

> 📘 원문 번역본: [Screen('Resolution') — 원문 충실 번역](../../docs-full-ko/Screen/Resolution.md)

지정한 화면 `screenNumber`의 현재 해상도, 주사율(refresh rate), 색 깊이를 담은 구조체 `oldResolution`을 반환하고, 선택 인자를 주면 새 디스플레이 설정을 적용합니다.

## 자주 쓰는 예시

```matlab
screenNumber = max(Screen('Screens'));
currentResolution = Screen('Resolution', screenNumber);             % 현재 해상도·주사율·색 깊이 조회
oldResolution = Screen('Resolution', screenNumber, 1920, 1080, 60); % 해상도 1920x1080, 주사율 60 Hz로 변경
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `screenNumber` | 디스플레이 설정을 조회·변경할 대상 화면 번호 | 생략 불가 |
| `newwidth`, `newheight` | 새로 설정할 화면 가로·세로 해상도 | 변경 안 함 (현재 설정 조회) |
| `newHz` | 새로 설정할 주사율(refresh rate) | 변경 안 함 |
| `newPixelSize` | 새로 설정할 프레임버퍼 색 깊이 (`32 bpp` 또는 `24 bpp` 기본값 유지 권장) | 변경 안 함 |
| `specialMode` | 용도를 정확히 알지 못하면 절대 건드리지 말아야 하는 내부용 플래그 | 생략 권장 |

## 주의할 점

- `newPixelSize`는 시스템 기본값(`32 bpp` 또는 `24 bpp`) 그대로 둡니다. `16 bpp`는 알파 블렌딩이 꺼지고 색 정밀도가 채널당 5비트로 떨어지며, `8 bpp`는 macOS 미지원 및 타 OS 화면 깨짐을 유발합니다(CLUT 애니메이션도 `32 bpp` 필수). 유효한 설정 조합은 `Screen('Resolutions')`로 미리 확인합니다.
- 모든 창을 닫고 종료하거나 MATLAB을 `quit`하면 시스템 기본 해상도로 자동 복구되지만, 다중 디스플레이 Linux 환경이거나 온스크린 창을 한 번도 열었다 닫지 않은 경우에는 자동 복구되지 않습니다.
- MS-Windows에서는 시스템 구성에 따라 동작이 보장되지 않습니다. Linux/X11에서 하나의 X-Screen에 여러 디스플레이가 묶여 있으면 `newwidth`·`newheight`만 반영되고 나머지는 무시되므로, 개별 출력 제어에는 `Screen('ConfigureDisplay')`를 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/Screen-Resolution](https://psychtoolbox.org/docs/Screen-Resolution) · 확인: 2026-12-23 · 관련: [Resolutions](Resolutions.md), [ConfigureDisplay](ConfigureDisplay.md), [Screens](Screens.md)</sub>
