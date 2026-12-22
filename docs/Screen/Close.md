# Screen('Close')

- **원문 URL**: https://psychtoolbox.org/docs/Screen-Close
- **확인 날짜**: 2026-12-22
- **번역 범위**: 공식 `Screen('Close')` 문서 전체 요약·재구성 (단일 닫기, 인자 생략 시 일괄 닫기, 핸들 벡터 닫기). 단, `Screen('CloseAll')`이나 `sca`의 동작은 본 원문에 미기재(`미확인`).

## 개요

`Screen('Close')`는 지정한 온스크린 창, 오프스크린 창, 또는 텍스처를 닫고 해제합니다.

```matlab
Screen('Close', [windowOrTextureIndex or list of textureIndices/offscreenWindowIndices]);
```

## 인자별 동작

| 호출 방식 | 동작 |
|---|---|
| `Screen('Close', handle)` | 지정한 온스크린 창, 오프스크린 창, 또는 텍스처 1개를 닫음 |
| `Screen('Close')` (인자 생략) | **모든 텍스처와 오프스크린 창**을 닫아 삭제하되, **일반 온스크린 창은 열린 상태로 유지** |
| `Screen('Close', [h1 h2 ...])` | 텍스처 또는 오프스크린 창 핸들 벡터를 전달하면 해당 목록에 포함된 항목만 선택적으로 닫음 |

## 사용 시 참고

- 실험 도중 자극용 텍스처나 오프스크린 창을 정리할 때 인자 없이 `Screen('Close')`를 호출해도 열린 온스크린 창은 닫히지 않습니다.
- 온스크린 창 자체를 닫으려면 해당 온스크린 창의 핸들을 명시적으로 전달해야 합니다.
- 별도 문서(`Screen('MakeTexture')`)에 따르면 `specialFlags == 32`로 생성한 텍스처는 인자 없는 `Screen('Close')`로 닫히지 않으며, `Screen('Close', textureIndex)`로 직접 닫아야 합니다.

## 원문 오류·오타 및 미확인 사항

- **원문 오류·오타**: 원문에서 별도의 오타나 오류는 확인되지 않았습니다.
- **미확인 사항**: 온스크린 창 핸들을 벡터에 섞어 전달했을 때의 동작, 이미 닫힌 핸들을 재전달했을 때의 동작, `Screen('CloseAll')`·`sca`와의 내부 차이: `미확인`

## 관련 함수

- `Screen('OpenWindow')`, `Screen('OpenOffscreenWindow')`
