# Datapixx('EnableDoutBacklightPulse') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Datapixx-EnableDoutBacklightPulse
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Datapixx('EnableDoutBacklightPulse') — DOUT15 연동 백라이트 펄스 제어 켜기](../../docs/PsychHardware/Datapixx-EnableDoutBacklightPulse.md)

---

##### Psychtoolbox > Datapixx.{mex*} 하위 함수

```matlab
Datapixx('EnableDoutBacklightPulse');
```

VIEWPixx 백라이트는 LED 배열로 구성되어 있습니다. `EnableDoutBacklightPulse`는 이러한 LED가 `DOUT15`의 상태에 따라 켜지거나 꺼지도록 합니다. `DOUT15`를 스트로브(strobe)하는 디지털 출력 스케줄을 사용하면 마이크로초 정밀도의 제시 시간으로 순간노출(tachistoscopic) 자극을 제시할 수 있습니다.

예시는 `DatapixxTscopeDemo`를 참고하십시오.

### 관련 항목 (See also)

`DisableDoutBacklightPulse`, `GetDoutStatus`
