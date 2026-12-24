# Screen('Rect')

- **원문 URL**: https://psychtoolbox.org/docs/Screen-Rect
- **확인 날짜**: 2026-12-23
- **번역 범위**: 공식 `Screen('Rect')` 문서 전체 요약·재구성 (창·**텍스처**·화면의 로컬 사각형 영역 조회, 좌측 상단 `(0, 0)` 원점 기준 및 스테레오 등 특수 출력 모드에서의 사용 가능 영역 안내, `realFBSize` 기본값 `0` vs `1` 동작). 단, 반환 벡터의 명시적 원소 순서·단위, **텍스처** 핸들에 대한 `realFBSize = 1` 동작, HiDPI 환경 기준, `See also` 목록은 원문 미기재(`미확인`).

## 개요

`Screen('Rect')`는 지정한 창, **텍스처** 또는 화면(`windowPointerOrScreenNumber`)의 로컬 사각형 영역(`rect`)을 반환합니다.

```matlab
rect=Screen('Rect', windowPointerOrScreenNumber [, realFBSize=0]);
```

## 인자 및 반환값

| 인자 / 반환값 | 기본값 | 설명 |
|---|---|---|
| `windowPointerOrScreenNumber` | (필수) | 로컬 사각형 영역을 조회할 창, **텍스처** 또는 화면 번호 |
| `realFBSize` | `0` | `0`이면 자극 그리기에 실제로 사용 가능한 영역 크기, `1`이면 창의 실제 프레임버퍼 크기 반환 |
| `rect` | — | 좌측 상단 모서리가 항상 `(0, 0)`인 로컬 사각형 영역 |

## `realFBSize` 동작 및 사용 목적

- **`realFBSize = 0` (기본값)**: 원문 그대로 좌측 상단 모서리가 항상 `(0, 0)`이며 대상 창 또는 화면의 사용 가능한 크기(`"useable size"`)를 담는 로컬 사각형 영역을 반환합니다.
  - **특수 출력 모드에서의 차이**: 특정 스테레오 디스플레이 모드(stereo display modes)나 특수 출력 모드에서는 자극 그리기에 실제로 사용할 수 있는 영역이 창이 차지하는 실제 영역보다 훨씬 작을 수 있습니다.
  - **예시**: 인터리브 스테레오 모드(interleaved stereo modes)에서는 창의 실질적인 사용 가능 높이가 실제 창 높이의 절반(`half`)에 불과합니다.
  - 따라서 창이나 화면에서 실제로 그릴 수 있는 유효 영역을 얻을 때는 이 함수를 사용합니다.
  - **[역주]** 원문에 `usable`의 이형 철자인 `"useable"`이 4차례 사용되었습니다.
- **`realFBSize = 1`**: 원문 그대로 창의 실제 프레임버퍼 크기(`"the real size of the windows framebuffer"`)를 반환합니다. 일반적인 사용자 코드(`user-code`)용이 아니라 주로 Psychtoolbox 내부 용도로 사용됩니다.
  - **[역주]** 원문에 `"the windows framebuffer"`로 소유격 아포스트로피가 빠져 있습니다(정확한 표기는 `"the window's framebuffer"`).

## 원문 미확인 사항

- 반환값 `rect`의 명시적 원소 배열 형식(`[left top right bottom]` 여부 및 픽셀 단위 명시): `미확인`
- **텍스처** 핸들을 전달했을 때 `realFBSize = 1`의 적용 여부: `미확인`
- HiDPI / Retina 디스플레이 환경에서 논리 픽셀 vs 물리 픽셀 반환 기준 및 다중 모니터 전역 좌표 조회 방법: `미확인`
- 공식 문서 `See also` 관련 함수 목록(원문 공란): `미확인`

## 관련 함수

- `미확인` (공식 원문 `See also` 항목 공란)
