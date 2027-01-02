# Datapixx('ResetAll') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Datapixx-ResetAll
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Datapixx('ResetAll') — 모든 장치 하드웨어 리셋 후 USB 재연결](../../docs/PsychHardware/Datapixx-ResetAll.md)

---

##### Psychtoolbox > Datapixx.{mex*} 하위 함수

```matlab
Datapixx('ResetAll');
```

다음 시퀀스를 호출합니다.

1. `DATAPixx` 하드웨어 리셋을 200마이크로초 동안 수행합니다.
2. `DATAPixx`의 USB 연결을 해제합니다.
3. `DATAPixx`를 USB에 다시 연결합니다.
4. 모든 장치에 대해 반복합니다.
