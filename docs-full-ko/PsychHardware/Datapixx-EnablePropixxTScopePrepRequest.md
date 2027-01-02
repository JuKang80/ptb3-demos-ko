# Datapixx('EnablePropixxTScopePrepRequest') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Datapixx-EnablePropixxTScopePrepRequest
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Datapixx('EnablePropixxTScopePrepRequest') — PROPixx T-Scope 표지 페이지 불러오기](../../docs/PsychHardware/Datapixx-EnablePropixxTScopePrepRequest.md)

---

##### Psychtoolbox > Datapixx.{mex*} 하위 함수

```matlab
Datapixx('EnablePropixxTScopePrepRequest');
```

현재 비디오 프레임이 끝나기를 기다린 뒤, T-Scope 동영상(movie)의 표지 페이지(cover page)를 불러와 표시합니다.

T-Scope는 `DisablePropixxTScopePrepRequest`에서 `EnablePropixxTScopePrepRequest`로의 전환이 필요하다는 점에 유의하십시오.

예시는 `Propixx10kHzTScopeDemo.m`을 참고하십시오.

### 관련 항목 (See also)

`EnablePropixxTScope`, `DisablePropixxTScopePrepRequest`, `WritePropixxTScopePages`, `SetPropixxTScopeSchedule`, `StartPropixxTScopeSchedule`
