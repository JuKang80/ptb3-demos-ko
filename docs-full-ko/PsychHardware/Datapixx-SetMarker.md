# Datapixx('SetMarker') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Datapixx-SetMarker
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Datapixx('SetMarker') — 현재 시간을 마커 레지스터에 래치](../../docs/PsychHardware/Datapixx-SetMarker.md)

---

##### Psychtoolbox > Datapixx.{mex*} 하위 함수

```matlab
Datapixx('SetMarker');
```

현재 Datapixx 시간 값을 마커 레지스터(marker register)에 래치(latch)합니다. 이어서 `RegWrVideoSync` 또는 `RegWrPixelSync`를 호출하면 비디오 자극 시작 타임태그(timetag)를 마이크로초(microsecond) 정밀도로 래치할 수 있습니다.

### 관련 항목 (See also)

`GetMarker`
