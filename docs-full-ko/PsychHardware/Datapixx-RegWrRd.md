# Datapixx('RegWrRd') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Datapixx-RegWrRd
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Datapixx('RegWrRd') — 레지스터 캐시 즉시 쓰고 스냅샷 다시 읽기](../../docs/PsychHardware/Datapixx-RegWrRd.md)

---

##### Psychtoolbox > Datapixx.{mex*} 하위 함수

```matlab
Datapixx('RegWrRd');
```

로컬 레지스터 캐시(register cache)의 변경 사항을 Datapixx에 즉시 기록한 다음, Datapixx 레지스터 스냅샷을 로컬 캐시로 다시 읽어 들입니다. 모든 Datapixx `Set*` 함수는 호스트의 로컬 레지스터 캐시에 빠르게 쓰기를 수행하고, 모든 Datapixx `Get*` 함수는 이 로컬 레지스터 캐시에서 빠르게 읽기를 수행합니다. `RegWrRd`는 캐시된 이러한 레지스터 변경 사항을 USB를 통해 Datapixx로 다시 기록한 뒤, USB를 통해 Datapixx 레지스터의 최신 스냅샷을 로컬 캐시로 업로드합니다.

### 관련 항목 (See also)

`RegWr`, `RegWrRdVideoSync`, `RegWrRdPixelSync`
