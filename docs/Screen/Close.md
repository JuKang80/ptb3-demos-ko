# Screen('Close') — 지정한 창이나 텍스처 닫기

> 📘 원문 번역본: [Screen('Close') — 원문 충실 번역](../../docs-full-ko/Screen/Close.md)

지정한 온스크린 창, 오프스크린 창 또는 텍스처를 닫고 메모리를 해제합니다. 인자를 생략하면 온스크린 창은 유지한 채 모든 텍스처와 오프스크린 창만 일괄 정리합니다.

## 자주 쓰는 예시

```matlab
Screen('Close', tex);           % 텍스처 또는 창 1개 닫기
Screen('Close', [tex1 tex2]);   % 핸들 벡터에 포함된 항목만 선택 닫기
Screen('Close');                % 모든 텍스처·오프스크린 창 닫기 (온스크린 창 유지)
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `windowOrTextureIndex` | 닫을 온스크린 창·오프스크린 창·텍스처 핸들 또는 텍스처·오프스크린 창 핸들 벡터 | 모든 텍스처와 오프스크린 창만 닫음 |

## 주의할 점

- 인자 없는 `Screen('Close')`는 열려 있는 온스크린 창을 닫지 않습니다. 온스크린 창을 닫으려면 핸들을 직접 전달하거나 `Screen('CloseAll')`을 호출합니다.
- `Screen('MakeTexture')`에서 `specialFlags == 32`로 만든 텍스처는 인자 없는 `Screen('Close')`로 닫히지 않으므로 핸들을 직접 지정해 닫아야 합니다.

---
<sub>출처: [psychtoolbox.org/docs/Screen-Close](https://psychtoolbox.org/docs/Screen-Close) · 확인: 2026-12-22 · 관련: [CloseAll](CloseAll.md), [OpenWindow](OpenWindow.md), [OpenOffscreenWindow](OpenOffscreenWindow.md), [MakeTexture](MakeTexture.md)</sub>
