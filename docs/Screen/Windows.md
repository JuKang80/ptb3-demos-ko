# Screen('Windows') — 열려 있는 모든 창 핸들 목록 조회

> 📘 원문 번역본: [Screen('Windows') — 원문 충실 번역](../../docs-full-ko/Screen/Windows.md)

현재 열려 있는 모든 온스크린 창과 오프스크린 창의 핸들 벡터 `windowPtrs`를 반환합니다.

## 자주 쓰는 예시

```matlab
openWindows = Screen('Windows');               % 열려 있는 모든 창 핸들 조회
windowCount = length(openWindows);             % 열려 있는 창 총개수 확인
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(입력 인자 없음)* | 추가 인자 없이 호출해 열린 온스크린·오프스크린 창 핸들 벡터 반환 | — |

## 주의할 점

- 반환 벡터에는 온스크린 창과 오프스크린 창이 함께 포함되므로, 온스크린 창만 골라내려면 `Screen(openWindows, 'WindowKind') == 1`과 조합해 필터링합니다.

---
<sub>출처: [psychtoolbox.org/docs/Screen-Windows](https://psychtoolbox.org/docs/Screen-Windows) · 확인: 2026-12-23 · 관련: [WindowKind](WindowKind.md), [OpenWindow](OpenWindow.md), [OpenOffscreenWindow](OpenOffscreenWindow.md), [CloseAll](CloseAll.md)</sub>
