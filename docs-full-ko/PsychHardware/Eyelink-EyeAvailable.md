# Eyelink('EyeAvailable') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Eyelink-EyeAvailable
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Eyelink('EyeAvailable') — 추적 중인 눈 데이터 확인](../../docs/PsychHardware/Eyelink-EyeAvailable.md)

---

##### Psychtoolbox > Eyelink.{mex*} 하위 함수

```matlab
eyeused = Eyelink('EyeAvailable')
```

사용 가능한 데이터에 따라 `0`(`LEFT_EYE`), `1`(`RIGHT_EYE`), 또는 `2`(`BINOCULAR`)를 반환합니다. 사용 가능한 데이터가 없으면 `-1`을 반환합니다. `STARTSAMPLES` 이벤트를 읽은 이후에만 유효합니다.
