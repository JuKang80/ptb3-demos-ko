# Screen('FinalizeMovie') — 동영상 파일 녹화 마무리 및 저장

> 📘 원문 번역본: [Screen('FinalizeMovie') — 원문 충실 번역](../../docs-full-ko/Screen/FinalizeMovie.md)

`Screen('CreateMovie')`로 생성하고 프레임을 추가한 동영상 파일 작성을 마무리해 파일시스템에 저장합니다.

## 자주 쓰는 예시

```matlab
moviePtr = Screen('CreateMovie', window, 'stimulus.mov', 1280, 720, 60);
% Screen('AddFrameToMovie', ...)로 프레임 녹화
Screen('FinalizeMovie', moviePtr);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `moviePtr` | `Screen('CreateMovie')`로 생성해 마무리·저장할 동영상 파일 핸들 | 생략 불가 |

## 주의할 점

- `CreateMovie` → `AddFrameToMovie`로 녹화한 뒤 `FinalizeMovie`를 호출해야 동영상 파일이 파일시스템에 정상적으로 마무리·저장됩니다.
- 녹화 중인 동영상 저장 마무리(`FinalizeMovie`)와 재생용 동영상 닫기(`CloseMovie`)는 역할이 다르므로 용도에 맞게 구분해 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/Screen-FinalizeMovie](https://psychtoolbox.org/docs/Screen-FinalizeMovie) · 확인: 2026-12-24 · 관련: [CreateMovie](CreateMovie.md), [AddFrameToMovie](AddFrameToMovie.md), [CloseMovie](CloseMovie.md), [PlayMovie](PlayMovie.md), [GetMovieImage](GetMovieImage.md), [GetMovieTimeIndex](GetMovieTimeIndex.md), [SetMovieTimeIndex](SetMovieTimeIndex.md)</sub>
