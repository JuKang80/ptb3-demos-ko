# Eyelink('CurrentMode') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Eyelink-CurrentMode
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Eyelink('CurrentMode') — 현재 트래커 상태 비트 플래그 조회](../../docs/PsychHardware/Eyelink-CurrentMode.md)

---

##### Psychtoolbox > Eyelink.{mex*} 하위 함수

```matlab
mode = Eyelink('CurrentMode')
```

현재 트래커 상태를 비트 플래그(bit flags)로 반환합니다. `-1`은 연결 끊김(disconnect), `0`은 알 수 없음(unknown)을 나타냅니다.
