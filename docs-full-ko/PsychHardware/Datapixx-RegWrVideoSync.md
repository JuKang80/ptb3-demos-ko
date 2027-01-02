# Datapixx('RegWrVideoSync') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Datapixx-RegWrVideoSync
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Datapixx('RegWrVideoSync') — 다음 수직 동기 펄스에서 레지스터 캐시 쓰기](../../docs/PsychHardware/Datapixx-RegWrVideoSync.md)

---

##### Psychtoolbox > Datapixx.{mex*} 하위 함수

```matlab
Datapixx('RegWrVideoSync');
```

다음 비디오 수직 동기(vertical sync) 펄스의 선행 에지(leading edge)에서 로컬 레지스터 캐시(register cache)의 변경 사항을 Datapixx에 기록합니다. 이는 비디오 프레임의 시작에 마이크로초 단위로 동기화하여 Datapixx 레지스터를 기록하는 좋은 방법입니다. 모든 Datapixx `Set*` 함수는 호스트의 로컬 레지스터 캐시에 빠르게 쓰기를 수행하고, 모든 Datapixx `Get*` 함수는 이 로컬 레지스터 캐시에서 빠르게 읽기를 수행합니다. `RegWrVideoSync`는 캐시된 이러한 레지스터 변경 사항을 USB를 통해 Datapixx로 다시 기록합니다. 캐시 쓰기(writeback) USB 메시지는 즉시 전송되며 이 함수는 빠르게 반환되지만, Datapixx 자체는 다음 수직 동기 펄스까지 기다렸다가 레지스터를 기록합니다.

이 호출 뒤에 `Screen('Flip', win)` 명령을 이어 실행하면 레지스터 쓰기를 새 비디오 이미지 제시에 동기화할 수 있습니다.

`Screen('Flip', win, when)` 형식을 사용하면 레지스터 캐시가 기록된 뒤 새 비디오 이미지가 여러 프레임 지연될 수 있다는 점에 유의하십시오.

예시는 `DatapixxDacSyncDemo.m`과 `DatapixxAdcAcquireDemo.m`을 참고하십시오.

### 관련 항목 (See also)

`RegWr`, `RegWrRdVideoSync`, `RegWrPixelSync`
