# Datapixx('EnablePropixxGcdShiftHardware') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Datapixx-EnablePropixxGcdShiftHardware
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Datapixx('EnablePropixxGcdShiftHardware') — PROPixx GCD 하드웨어 이동 제어 켜기](../../docs/PsychHardware/Datapixx-EnablePropixxGcdShiftHardware.md)

---

##### Psychtoolbox > Datapixx.{mex*} 하위 함수

```matlab
Datapixx('EnablePropixxGcdShiftHardware');
```

시선 연동 디스플레이(Gaze Contingent Display)의 이동을 하드웨어로 제어할 수 있도록 활성화합니다. 이 모드에서는 이동량이 디지털 또는 아날로그 입력에서 제공되어야 합니다. 또한 PROPixx가 데이터를 획득할 수 있도록 하드웨어 브리지(Hardware bridge) 같은 경로도 활성화해야 합니다.

예시는 `PROPixxGCDDemo.m`을 참고하십시오.

### 관련 항목 (See also)

`DisablePropixxGcdShiftHardware`, `EnablePropixxGcdShiftHardwareBridge`
