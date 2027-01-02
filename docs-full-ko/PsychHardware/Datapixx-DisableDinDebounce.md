# Datapixx('DisableDinDebounce') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Datapixx-DisableDinDebounce
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Datapixx('DisableDinDebounce') — 디지털 입력 디바운스 끄기](../../docs/PsychHardware/Datapixx-DisableDinDebounce.md)

---

##### Psychtoolbox > Datapixx.{mex*} 하위 함수

```matlab
Datapixx('DisableDinDebounce');
```

디지털 입력의 30밀리초 디바운스(debounce) 간격을 비활성화합니다. 병렬 포트(parallel port) 데이터를 로깅할 때처럼 빠르게 연속으로 발생하는 여러 입력 전환을 로깅할 때 유용합니다.

예시는 `DatapixxDin*Demo` 파일들을 참고하십시오.

### 관련 항목 (See also)

`EnableDinDebounce`, `GetDinStatus`
