# Datapixx('EnableGcdShiftHardwareBridge') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Datapixx-EnableGcdShiftHardwareBridge
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Datapixx('EnableGcdShiftHardwareBridge') — PROPixx 시선 위치 하드웨어 브리지 전송 켜기](../../docs/PsychHardware/Datapixx-EnableGcdShiftHardwareBridge.md)

---

##### Psychtoolbox > Datapixx.{mex*} 하위 함수

```matlab
Datapixx('EnableGcdShiftHardwareBridge');
```

컨트롤러가 시선 위치(eye position)를 PROPixx로 전송하도록 활성화합니다. 시선 위치는 모든 수평 주사선 끝에서 비디오 신호를 통해 전송됩니다.

또한 `SetHardwareBridgeMode`를 사용하여 모드를 선택해야 합니다.

예시는 `PROPixxGCDDemo.m`을 참고하십시오.

### 관련 항목 (See also)

`DisableGcdShiftHardwareBridge`, `SetHardwareBridgeMode`
