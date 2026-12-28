# Screen('CopyWindow') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Screen-CopyWindow
> 확인 날짜: 2026-12-29
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Screen('CopyWindow') — 창 간 이미지 복사](../../docs/Screen/CopyWindow.md)

---

##### Psychtoolbox > Screen.{mex*} 하위 함수

```matlab
Screen('CopyWindow',srcWindowPtr,dstWindowPtr,[srcRect],[dstRect],[copyMode])
```

두 창(온스크린 창 또는 오프스크린 창) 사이에서 이미지를 빠르게 복사합니다.

온스크린 창의 내용은 온스크린 창의 백 버퍼(back buffer)에서 복사되거나, 이미징 파이프라인(imaging pipeline)이 활성화된 경우 온스크린 창의 드로 버퍼(draw buffer)에서 복사되며, 온스크린 창의 프런트 버퍼(front buffer)에서는 절대 복사되지 않습니다.

`srcRect`와 `dstRect`는 기본적으로 각각 `srcWindowPtr`와 `dstWindowPtr` 창의 크기로 설정됩니다. `[copyMode]`는 입력 인자로 받아들이지만 현재는 무시됩니다.

`CopyWindow`는 주로 PTB-2와의 호환성을 위해 유지되는 함수입니다. 이미지를 정말 빠르게 복사하려면 `'MakeTexture'`와 `'DrawTexture'` 명령을 사용하십시오. 이 명령들은 회전 그리기와 고급 블렌딩 연산도 지원합니다.

현재 `CopyWindow` 구현에는 구형 그래픽 카드에서 적용되는 몇 가지 제약이 있으며, 최신 그래픽 카드에서는 더 이상 적용되지 않을 수 있습니다.

- 오프스크린 창에서 **동일한** 오프스크린 창으로 복사할 수 없습니다.
- 온스크린 창에서 **다른** 온스크린 창으로 복사할 수 없습니다.
- Onscreen -> Offscreen 복사에서는 `sourceRect`와 `targetRect`의 크기가 일치해야 합니다.

### 관련 항목 (See also)

`PutImage`, `GetImage`, `OpenOffscreenWindow`, [MakeTexture](MakeTexture.md), [DrawTexture](DrawTexture.md)
