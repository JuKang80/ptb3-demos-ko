# Screen('CloseMovie') — 동영상 객체 닫기 및 리소스 해제

> 📘 원문 번역본: [Screen('CloseMovie') — 원문 충실 번역](../../docs-full-ko/Screen/CloseMovie.md)

`moviePtr`로 지정한 동영상 객체를 닫고 연결된 모든 리소스를 해제합니다. 인자를 생략하면 열려 있는 모든 동영상을 한꺼번에 닫습니다.

## 자주 쓰는 예시

```matlab
Screen('CloseMovie', moviePtr); % 지정한 동영상 1개 닫기
Screen('CloseMovie');           % 열려 있는 모든 동영상 닫기
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `moviePtr` | 닫을 동영상 객체 핸들 | 열려 있는 모든 동영상을 닫음 |

## 주의할 점

- `moviePtr`를 생략하면 현재 열린 모든 동영상이 일괄 종료되므로, 여러 동영상을 동시에 다룰 때는 닫을 핸들을 명시합니다.

---
<sub>출처: [psychtoolbox.org/docs/Screen-CloseMovie](https://psychtoolbox.org/docs/Screen-CloseMovie) · 확인: 2026-12-24 · 관련: [OpenMovie](OpenMovie.md), [PlayMovie](PlayMovie.md), [GetMovieImage](GetMovieImage.md), [GetMovieTimeIndex](GetMovieTimeIndex.md), [SetMovieTimeIndex](SetMovieTimeIndex.md)</sub>
