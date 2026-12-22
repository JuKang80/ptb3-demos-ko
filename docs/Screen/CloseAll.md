# Screen('CloseAll')

- **원문 URL**: https://psychtoolbox.org/docs/Screen-CloseAll
- **확인 날짜**: 2026-12-22
- **번역 범위**: 공식 `Screen('CloseAll')` 문서 전체 요약·재구성 (일괄 종료 대상 및 리소스 해제). 단, 해제되지 않고 남는 예외 리소스 목록과 `sca` 래퍼 함수의 추가 정리 동작은 원문 미기재(`미확인`).

## 개요

`Screen('CloseAll')`은 현재 열려 있는 모든 **온스크린 창**, 오프스크린 창, **텍스처**, 동영상(movies), 비디오 소스(video sources)를 한꺼번에 닫고 리소스를 해제합니다.

```matlab
Screen('CloseAll');
```

## 동작 요약

- 열려 있는 모든 **온스크린 창**과 오프스크린 창을 닫습니다.
- 생성된 모든 **텍스처**, 동영상, 비디오 소스를 함께 닫습니다.
- 원문 그대로: 거의 모든 리소스를 해제합니다(`"Release nearly all ressources."`).
  - **[역주]** 원문에 `"ressources"`(`resources`의 오타)가 있습니다.

## 사용 시 참고

- 인자 없이 호출하는 `Screen('Close')`는 텍스처와 오프스크린 창만 닫고 온스크린 창을 열어 두는 반면, `Screen('CloseAll')`은 온스크린 창까지 포함해 화면·비디오 관련 리소스를 일괄 정리할 때 사용합니다.

## 원문 미확인 사항

- `"nearly all"`에서 제외되어 해제되지 않고 유지되는 구체적 리소스 목록: `미확인`
- `sca` 래퍼 명령이 `Screen('CloseAll')` 외에 추가로 복원하는 상태(커서 표시, 우선순위 등): `미확인`
- 오디오(`PsychPortAudio`)·키보드 큐 등 `Screen` 외부 서브시스템에 미치는 영향 여부: `미확인`

## 관련 함수

- `OpenWindow`, `OpenOffscreenWindow`
