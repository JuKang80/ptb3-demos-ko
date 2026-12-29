# Screen('Resolutions') — 지원되는 디스플레이 설정 목록 조회

> 📘 원문 번역본: [Screen('Resolutions') — 원문 충실 번역](../../docs-full-ko/Screen/Resolutions.md)

지정한 화면 `screenNumber`(및 Linux의 선택적 출력 `outputId`)에서 지원하는 모든 해상도·색 깊이·주사율(refresh rate) 조합 목록을 구조체 배열 `resolutions`로 반환합니다.

## 자주 쓰는 예시

```matlab
screenNumber = max(Screen('Screens'));
supportedResolutions = Screen('Resolutions', screenNumber);    % 지원하는 모든 해상도·주사율 조합 조회
outputResolutions = Screen('Resolutions', screenNumber, 0);    % Linux에서 특정 출력(outputId)의 지원 목록 조회
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `screenNumber` | 지원 디스플레이 설정을 조회할 화면 번호 | 생략 불가 |
| `outputId` | 조회할 개별 디스플레이 출력 지정자 (현재 Linux에서만 반영, 타 OS는 무시) | 해당 화면의 통합 설정 반환 |

## 주의할 점

- 조회한 조합을 `Screen('Resolution')`으로 적용할 때도 색 깊이는 기본값(`32 bpp` 또는 `24 bpp`, CLUT 애니메이션은 `32 bpp`)을 유지합니다. `16 bpp`는 알파 블렌딩 비활성화와 채널당 5비트 색 저하를, `8 bpp`는 macOS 미지원과 화면 깨짐을 유발합니다.
- MS-Windows에서는 환경에 따라 정상 동작하지 않을 수 있습니다.
- 저수준 `Screen('Resolutions')`/`Screen('Resolution')`보다 `PsychOneLiners` 디렉터리의 해상도 전환 헬퍼 함수를 쓰는 편이 더 간편할 수 있습니다.

---
<sub>출처: [psychtoolbox.org/docs/Screen-Resolutions](https://psychtoolbox.org/docs/Screen-Resolutions) · 확인: 2026-12-24 · 관련: [Resolution](Resolution.md), [ConfigureDisplay](ConfigureDisplay.md), [PixelSizes](PixelSizes.md)</sub>
