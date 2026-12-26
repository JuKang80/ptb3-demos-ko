# sca

- **원문 URL**: https://psychtoolbox.org/docs/sca
- **확인 날짜**: 2026-12-26
- **번역 범위**: 공식 원문 기반 한국어 설명·요약 (역할, `Screen('CloseAll')` 외 추가 복구 동작 및 MATLAB GUI 우회 처리)

## 개요

`sca`는 자주 쓰이는 `Screen('CloseAll');` 명령을 짧게 줄여 호출하는 편의 래퍼(wrapper) 함수로, 열려 있는 모든 온스크린 창을 닫고 디스플레이·커서 상태를 정리합니다. (공식 소스 경로: `Psychtoolbox/PsychOneliners/sca.m`)

```matlab
sca
```

## 수행하는 동작

단순히 `Screen('CloseAll')`만 실행하는 것이 아니라 다음 정리 작업도 함께 수행합니다.

- 숨겨져 있던 마우스 커서를 다시 표시(`ShowCursor`에 해당)
- 실험 중 변경된 그래픽 카드 감마 테이블(CLUT)을 원래 상태로 복원
- 다중 X-Screen Linux 환경에서 마우스 커서를 `screen 0` 중앙으로 되돌리는 등 저수준 디스플레이 시스템 상태 복구
- MATLAB 환경에서 해상도 전환 및 전체화면 모드 진입·이탈 시 발생할 수 있는 MATLAB Java GUI 버그에 대한 우회 처리 수행

## 활용 참고

- 실험 종료 직전이나 `try ... catch` 오류 복구 블록에 넣어 두면, 스크립트가 중단되더라도 전체화면 창에 갇히지 않고 안전하게 바탕화면과 커서를 복구할 수 있습니다.
- **[역주]** `PsychOneliners` 색인 한 줄 요약에는 `"Using this is a good way to make your code obscure."`라는 농담 섞인 주석이 남아 있지만, 실제 공식 데모(`PsychDemos`) 전반에서는 `sca`가 표준 종료 명령으로 널리 사용됩니다.

## 관련 함수

- `Screen('CloseAll')`, `ShowCursor`, `RestoreCluts`
