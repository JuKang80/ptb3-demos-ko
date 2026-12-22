# Screen('WindowSize')

- **원문 URL**: https://psychtoolbox.org/docs/Screen-WindowSize
- **확인 날짜**: 2026-12-23
- **번역 범위**: 공식 `Screen('WindowSize')` 문서 전체 요약·재구성 (창/화면 픽셀 크기 반환, `realFBSize` 기본값 `0` vs `1` 동작 및 사용 목적). 단, 오프스크린 창·텍스처 핸들 전달 시 세부 동작과 HiDPI 환경에서의 픽셀 반환 기준은 원문 미기재(`미확인`).

## 개요

`Screen('WindowSize')`는 지정한 창 또는 화면(`windowPointerOrScreenNumber`)의 너비(`width`)와 높이(`height`)를 픽셀(pixel) 단위로 반환합니다.

```matlab
[width, height]=Screen('WindowSize', windowPointerOrScreenNumber [, realFBSize=0]);
```

## 인자 및 반환값

| 인자 / 반환값 | 기본값 | 설명 |
|---|---|---|
| `windowPointerOrScreenNumber` | (필수) | 크기를 조회할 창 핸들 또는 화면 번호 |
| `realFBSize` | `0` | `0`이면 사용자가 실제로 그릴 수 있는 영역 크기, `1`이면 창의 실제 프레임버퍼 크기 반환 |
| `width`, `height` | — | 대상 창 또는 화면의 너비와 높이(픽셀 단위) |

## `realFBSize` 동작 비교

- **`realFBSize = 0` (기본값)**: 원문 그대로 사용 가능한 크기(`"the useable size in pixels is returned, ie., the size of the area usercode can draw to"`)를 픽셀 단위로 반환합니다.
  - **[역주]** 원문에 `"useable"`(`usable`의 이형 철자), `"ie.,"`(`i.e.,`의 마침표 누락), `"usercode"`(바로 아래 문장에서는 `"user-code"`로 표기)가 쓰였습니다.
- **`realFBSize = 1`**: 원문 그대로 창의 실제 프레임버퍼 크기(`"the real size of the windows framebuffer"`)를 반환합니다.
  - **[역주]** 원문에 `"the windows framebuffer"`로 소유격 아포스트로피가 빠져 있습니다(정확한 표기는 `"the window's framebuffer"`).
- **크기가 달라지는 이유**: 일부 스테레오 디스플레이 모드(stereo display modes)나 고색정밀도 디스플레이 모드(high color precision display modes)에서는 내부 조정이 필요하므로, 사용자 그리기 영역 크기와 실제 프레임버퍼 크기가 다를 수 있습니다.
- **사용 권장 대상**: `realFBSize = 1` 설정은 일반적인 사용자 코드용이 아니라 주로 Psychtoolbox 내부 용도로 사용됩니다.

## 원문 미확인 사항

- `windowPointerOrScreenNumber`에 오프스크린 창이나 **텍스처** 핸들을 전달했을 때의 `realFBSize` 적용 여부: `미확인`
- HiDPI / Retina 디스플레이 환경에서 반환값이 논리 픽셀인지 물리 픽셀인지 여부: `미확인`
- `realFBSize`에 `0`과 `1` 이외의 값을 전달했을 때의 처리 동작: `미확인`

## 관련 함수

- `Screen('Rect')`
