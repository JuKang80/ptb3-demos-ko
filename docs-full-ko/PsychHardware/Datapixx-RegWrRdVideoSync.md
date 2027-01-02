# Datapixx('RegWrRdVideoSync') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Datapixx-RegWrRdVideoSync
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Datapixx('RegWrRdVideoSync') — 다음 수직 동기 펄스에서 쓰고 다시 읽기](../../docs/PsychHardware/Datapixx-RegWrRdVideoSync.md)

---

##### Psychtoolbox > Datapixx.{mex*} 하위 함수

```matlab
Datapixx('RegWrRdVideoSync');
```

다음 비디오 수직 동기(vertical sync) 펄스의 선행 에지(leading edge)에서 로컬 레지스터 캐시(register cache)의 변경 사항을 Datapixx에 기록한 다음, Datapixx 레지스터 스냅샷을 로컬 캐시로 다시 읽어 들입니다. 이는 비디오 프레임의 시작에 마이크로초 단위로 동기화하여 Datapixx 레지스터를 기록하고, 수직 동기 펄스가 시작된 뒤까지 프로그램 실행을 일시 중지하는 좋은 방법입니다. 모든 Datapixx `Set*` 함수는 호스트의 로컬 레지스터 캐시에 빠르게 쓰기를 수행하고, 모든 Datapixx `Get*` 함수는 이 로컬 레지스터 캐시에서 빠르게 읽기를 수행합니다. `RegWrRdVideoSync`는 캐시된 이러한 레지스터 변경 사항을 USB를 통해 Datapixx로 다시 기록한 뒤, USB를 통해 Datapixx 레지스터의 최신 스냅샷이 반환되기를 기다립니다. 캐시 쓰기(writeback) USB 메시지는 즉시 전송되지만, Datapixx 자체는 다음 수직 동기 펄스까지 기다렸다가 레지스터를 기록합니다.

`RegWrRdVideoSync`는 수직 동기 시작 이후 레지스터가 다시 읽혀졌을 때 반환합니다.

### 관련 항목 (See also)

`RegWrRd`, `RegWrVideoSync`, `RegWrRdPixelSync`
