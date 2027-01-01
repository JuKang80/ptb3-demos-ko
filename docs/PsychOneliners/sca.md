# sca — 모든 화면 닫고 디스플레이 상태 복구

> 📘 원문 번역본: [sca — 원문 충실 번역](../../docs-full-ko/PsychOneliners/sca.md)

열려 있는 모든 Psychtoolbox 온스크린 창을 닫고 마우스 커서와 그래픽 카드 감마 테이블(CLUT)을 원래 상태로 되돌립니다. `Screen('CloseAll')`을 짧게 줄여 호출하면서 디스플레이와 GUI 복구까지 함께 처리합니다.

## 자주 쓰는 예시

```matlab
Screen('Flip', window);
WaitSecs(1);
sca;
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(입력 인자 없음)* | 추가 인자 없이 호출해 모든 창을 닫고 커서·CLUT·디스플레이 상태 복구 | — |

## 주의할 점

- 단순 `Screen('CloseAll')` 외에 숨겨진 마우스 커서 표시(`ShowCursor`), 감마 테이블(CLUT) 복원, 다중 X-Screen Linux 커서 위치 초기화, 전체화면 전환 시 MATLAB Java GUI 버그 우회 처리까지 함께 수행합니다.
- 실험 종료 직전과 `try ... catch` 오류 복구 블록에 넣어 두면, 스크립트가 중간에 중단되어도 전체화면 창에 갇히지 않고 안전하게 바탕화면으로 복귀합니다.

---
<sub>출처: [psychtoolbox.org/docs/sca](https://psychtoolbox.org/docs/sca) · 확인: 2026-12-26 · 관련: [CloseAll](../Screen/CloseAll.md), [ShowCursor](../PsychBasic/ShowCursor.md), [OpenWindow](../Screen/OpenWindow.md)</sub>
