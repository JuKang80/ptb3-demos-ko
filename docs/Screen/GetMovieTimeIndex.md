# Screen('GetMovieTimeIndex') — 동영상 현재 재생 시점 조회

> 📘 원문 번역본: [Screen('GetMovieTimeIndex') — 원문 충실 번역](../../docs-full-ko/Screen/GetMovieTimeIndex.md)

동영상 객체 `moviePtr`의 현재 시간 인덱스(`timeindex`)를 반환합니다.

## 자주 쓰는 예시

```matlab
currentTimeIndex = Screen('GetMovieTimeIndex', moviePtr);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `moviePtr` | 현재 시간 위치를 조회할 동영상 객체 핸들 | 생략 불가 |

반환값 `timeindex`는 동영상 객체의 현재 시간 인덱스입니다.

## 주의할 점

- 동영상의 현재 재생 위치를 원하는 시점으로 이동하려면 `Screen('SetMovieTimeIndex')`를 사용합니다.
- 각 프레임의 정확한 제시 타임스탬프가 필요하다면 `Screen('GetMovieImage')`의 두 번째 반환값 `timeindex`를 함께 확인합니다.

---
<sub>출처: [psychtoolbox.org/docs/Screen-GetMovieTimeIndex](https://psychtoolbox.org/docs/Screen-GetMovieTimeIndex) · 확인: 2026-12-24 · 관련: [SetMovieTimeIndex](SetMovieTimeIndex.md), [GetMovieImage](GetMovieImage.md), [PlayMovie](PlayMovie.md), [CloseMovie](CloseMovie.md)</sub>
