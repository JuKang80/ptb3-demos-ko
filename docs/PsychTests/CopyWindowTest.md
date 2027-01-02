# CopyWindowTest — Screen('CopyWindow') 경로별 정확성 테스트

> 📘 원문 번역본: [CopyWindowTest — 원문 충실 번역](../../docs-full-ko/PsychTests/CopyWindowTest.md)

오프스크린 창과 온스크린 창 사이의 4가지 `Screen('CopyWindow')` 복사 경로에서 사각형 영역이 5x5 격자로 정확히 복제되는지 육안 검증하는 테스트 함수입니다.

## 자주 쓰는 예시

```matlab
CopyWindowTest;           % 기본 이미징 파이프라인 빠른 오프스크린 경로 테스트
CopyWindowTest(1);        % 레거시 오프스크린 경로(uselegacy=1) 강제 테스트
CopyWindowTest(0, 1, 2);  % 대상 사각형을 2배 확대해 복사 테스트
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `uselegacy` | `1`이면 `ConserveVRAM` 플래그 `2^24`로 레거시 오프스크린 경로를 강제 테스트 | `0` (이미징 파이프라인 빠른 경로) |
| `sf` | 원본 영역(`sourceRect`) 배율 | `1` |
| `sd` | 대상 영역(`targetRect`) 배율 | `1` |

## 주의할 점

- `CopyWindow`는 같은 오프스크린 창 내부 복사나 서로 다른 온스크린 창 간 복사를 지원하지 않으며, 온스크린→오프스크린 복사에서는 `sourceRect`와 `targetRect` 크기가 같아야 합니다.
- 2012년부터는 이미징 파이프라인 기반 빠른 오프스크린 창이 기본이며, 레거시 경로(`ConserveVRAM` `2^24`, `help ConserveVRAMSettings` 참고)는 부동소수점 프레임버퍼·멀티샘플 안티앨리어싱·3D 가림 검사를 지원하지 않으므로 드라이버 버그 회피 목적이 아니면 쓰지 않습니다.
- 자동 판정이 아니라 화면에 그려진 결과를 육안으로 확인해야 합니다. 파일 위치는 `Psychtoolbox/PsychTests/CopyWindowTest.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/CopyWindowTest](https://psychtoolbox.org/docs/CopyWindowTest) · 확인: 2026-12-25 · 관련: [CopyWindow](../Screen/CopyWindow.md), [OpenOffscreenWindow](../Screen/OpenOffscreenWindow.md), [OpenWindow](../Screen/OpenWindow.md)</sub>
