# Datapixx('WritePropixxTScopePages') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Datapixx-WritePropixxTScopePages
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Datapixx('WritePropixxTScopePages') — T-Scope 이미지 페이지 쓰기](../../docs/PsychHardware/Datapixx-WritePropixxTScopePages.md)

---

##### Psychtoolbox > Datapixx.{mex*} 하위 함수

```matlab
Datapixx('WritePropixxTScopePages', pageIndex, pageData);
```

1개 이상의 T-Scope 이미지를 PROPixx RAM으로 다운로드합니다.

T-Scope 이미지는 1920 * 1080비트 = 2,073,600비트 = 259,200바이트입니다. T-Scope 이미지는 리틀 엔디언(little-endian) 방식으로 저장되므로 바이트 0의 비트 0이 좌상단 픽셀을 제어합니다.

T-Scope 동영상에 사용할 수 있는 최대 페이지 수는 PROPixx에서 사용 가능한 RAM 용량에 따라 달라집니다. 현재 PROPixx에는 2GB의 RAM이 탑재되어 있으며, 상위 32MB는 예약되어 있으므로 T-Scope용으로 2016 MB가 남습니다. T-Scope 페이지는 PROPixx 내부에 256kB 경계(boundary)로 저장되므로 최대 8064개의 T-Scope 페이지를 사용할 수 있습니다.

- `pageIndex`: 쓰기를 시작할 위치(1-8064 범위)를 나타냅니다.
- `pageData`: 쓸 데이터를 담은 부호 없는 문자(unsigned character) 배열입니다. `pageData`의 크기는 259,200바이트의 정수배여야 하며, 이 크기에 따라 쓸 페이지 수가 결정됩니다.

예시는 `Propixx10kHzTScopeDemo.m`을 참고하십시오.

### 관련 항목 (See also)

`EnablePropixxTScope`, `EnablePropixxTScopePrepRequest`, `SetPropixxTScopeSchedule`, `StartPropixxTScopeSchedule`
