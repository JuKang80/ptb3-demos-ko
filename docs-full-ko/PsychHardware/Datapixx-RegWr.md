# Datapixx('RegWr') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Datapixx-RegWr
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Datapixx('RegWr') — 레지스터 캐시 변경을 장치에 즉시 쓰기](../../docs/PsychHardware/Datapixx-RegWr.md)

---

##### Psychtoolbox > Datapixx.{mex*} 하위 함수

```matlab
Datapixx('RegWr');
```

로컬 레지스터 캐시(register cache)의 변경 사항을 Datapixx에 즉시 기록합니다. 모든 Datapixx `Set*` 함수는 호스트의 로컬 레지스터 캐시에 빠르게 쓰기를 수행하고, 모든 Datapixx `Get*` 함수는 이 로컬 레지스터 캐시에서 빠르게 읽기를 수행합니다. `RegWr`은 캐시된 이러한 레지스터 변경 사항을 USB를 통해 Datapixx로 다시 기록합니다.

### 관련 항목 (See also)

`RegWrRd`, `RegWrVideoSync`, `RegWrPixelSync`
