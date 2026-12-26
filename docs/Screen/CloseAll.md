# Screen('CloseAll') — 모든 창·텍스처·비디오 리소스 일괄 닫기

> 📘 원문 번역본: [Screen('CloseAll') — 원문 충실 번역](../../docs-full-ko/Screen/CloseAll.md)

열려 있는 모든 온스크린 창, 오프스크린 창, 텍스처, 동영상, 비디오 소스를 한꺼번에 닫고 거의 모든 리소스를 해제합니다.

## 자주 쓰는 예시

```matlab
% 실험 종료 또는 오류 정리 시 모든 Screen 리소스 일괄 해제
Screen('CloseAll');
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| (없음) | 추가 인자 없이 호출합니다. | — |

## 주의할 점

- 온스크린 창까지 모두 닫습니다. 온스크린 창은 유지한 채 텍스처와 오프스크린 창만 정리하려면 인자 없이 `Screen('Close')`를 호출합니다.

---
<sub>출처: [psychtoolbox.org/docs/Screen-CloseAll](https://psychtoolbox.org/docs/Screen-CloseAll) · 확인: 2026-12-22 · 관련: [Close](Close.md), [OpenWindow](OpenWindow.md), [OpenOffscreenWindow](OpenOffscreenWindow.md), [sca](../PsychOneliners/sca.md)</sub>
