# Eyelink('GetTrackerVersion') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Eyelink-GetTrackerVersion
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Eyelink('GetTrackerVersion') — 연결된 트래커 버전 조회](../../docs/PsychHardware/Eyelink-GetTrackerVersion.md)

---

##### Psychtoolbox > Eyelink.{mex*} 하위 함수

```matlab
[version , versionString] = Eyelink('GetTrackerVersion')
```

반환값: 연결되지 않았으면 `0`, EyeLink I이면 `1`, EyeLink II이면 `2`를 반환합니다.
`<versionString>`은 `'EYELINK I'` 또는 `'EYELINK II x.xx'`이며, 여기서 `'x.xx'`는 소프트웨어 버전입니다.
