# Screen('Close') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Screen-Close
> 확인 날짜: 2026-12-29
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Screen('Close') — 지정한 창이나 텍스처 닫기](../../docs/Screen/Close.md)

---

##### Psychtoolbox > Screen.{mex*} 하위 함수

```matlab
Screen('Close', [windowOrTextureIndex or list of textureIndices/offscreenWindowIndices]);
```

온스크린 창, 오프스크린 창 또는 텍스처를 닫습니다. 선택적 인자인 `windowOrTextureIndex`를 제공하지 않으면 일반 온스크린 창은 열린 상태로 남겨 둔 채 모든 텍스처와 오프스크린 창만 닫고 삭제합니다. 오프스크린 창이나 텍스처 전체가 아니라 일부만 닫고 싶다면, 텍스처/오프스크린 창 핸들의 벡터를 전달할 수도 있으며 해당 벡터에 포함된 모든 핸들이 닫힙니다.

### 관련 항목 (See also)

[OpenWindow](OpenWindow.md), `OpenOffscreenWindow`
