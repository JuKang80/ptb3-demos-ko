# Screen('SetMovieTimeIndex') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Screen-SetMovieTimeIndex
> 확인 날짜: 2026-12-29
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Screen('SetMovieTimeIndex') — 동영상 재생 위치(시간·프레임) 이동](../../docs/Screen/SetMovieTimeIndex.md)

---

##### Psychtoolbox > Screen.{mex*} 하위 함수

```matlab
[oldtimeindex] = Screen('SetMovieTimeIndex', moviePtr, timeindex [, indexIsFrames=0]);
```

핸들 `'moviePtr'`에 해당하는 동영상 객체의 현재 시간 인덱스(time index)를 설정합니다.

새 시간 인덱스는 `'timeindex'`에 지정합니다. 기본적으로 또는 선택적 `'indexIsFrames'` 플래그가 `0`으로 설정된 경우, `'timeindex'`는 동영상 시간 기준 초(seconds) 단위입니다. `'indexIsFrames'`가 `1`로 설정된 경우, `'timeindex'`는 동영상 시작 시점의 첫 번째 프레임을 프레임 `0`으로 하는 프레임 단위 인덱스(frameindex)로 해석됩니다.

일반적으로 프레임 단위로 새 `timeindex`를 지정하는 것보다 초 단위로 지정하는 것이 더 빠릅니다.

이 함수는 선택적으로 이전 위치를 초 단위로 반환 인자 `'oldtimeindex'`에 반환합니다.

### 관련 항목 (See also)

[CloseMovie](CloseMovie.md), [PlayMovie](PlayMovie.md), [GetMovieImage](GetMovieImage.md), [GetMovieTimeIndex](GetMovieTimeIndex.md), [SetMovieTimeIndex](SetMovieTimeIndex.md)
