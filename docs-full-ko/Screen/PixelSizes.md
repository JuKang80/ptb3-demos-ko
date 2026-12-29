# Screen('PixelSizes') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Screen-PixelSizes
> 확인 날짜: 2026-12-29
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Screen('PixelSizes') — 지원 가능한 픽셀 색 깊이 목록 조회](../../docs/Screen/PixelSizes.md)

---

##### Psychtoolbox > Screen.{mex*} 하위 함수

```matlab
pixelSizes=Screen('PixelSizes', windowPtrOrScreenNumber)
```

현재 높이(height) 및 너비(width) 설정에서 이 화면이 사용할 수 있는 모든 가능한 `pixelSizes`를 나열합니다. `pixelSizes`는 비트 단위의 단일 픽셀 색 깊이(color depth) — bpp(bits per pixel)라고도 함 — 를 의미합니다. 높이 및 너비 설정을 변경하면 사용 가능한 색 깊이가 달라질 수 있습니다.

### 관련 항목 (See also)

`Resolutions`, `Resolution`
