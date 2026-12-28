# Screen('CloseMovie') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Screen-CloseMovie
> 확인 날짜: 2026-12-29
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Screen('CloseMovie') — 동영상 객체 닫기 및 리소스 해제](../../docs/Screen/CloseMovie.md)

---

##### Psychtoolbox > Screen.{mex*} 하위 함수

```matlab
Screen('CloseMovie' [, moviePtr=all]);
```

`'moviePtr'`로 지정한 동영상 객체를 닫고 연결된 모든 리소스를 해제합니다.

`'moviePtr'`를 생략하면 열려 있는 모든 동영상이 닫힙니다.

### 관련 항목 (See also)

`PlayMovie`, `GetMovieImage`, `GetMovieTimeIndex`, `SetMovieTimeIndex`
