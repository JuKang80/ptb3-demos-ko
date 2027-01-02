# Datapixx('SetGcdShiftHardwareTransform') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Datapixx-SetGcdShiftHardwareTransform
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Datapixx('SetGcdShiftHardwareTransform') — 하드웨어 입력과 픽셀 이동 변환 정하기](../../docs/PsychHardware/Datapixx-SetGcdShiftHardwareTransform.md)

---

##### Psychtoolbox > Datapixx.{mex*} 하위 함수

```matlab
Datapixx('SetGcdShiftHardwareTransform', xGain, xOffset, yGain, yOffset);
```

시선 연동 디스플레이(gaze contingent displays)에서 하드웨어 입력과 픽셀 이동(pixel shifts) 간의 변환을 지정합니다.

PROPixx 컨트롤러는 하드웨어 입력을 x/y 픽셀 이동으로 매핑할 때 이득(gain)과 오프셋(offset)을 적용합니다. Gain 항은 풀스케일(full-scale) 하드웨어 입력에 대해 이미지를 몇 픽셀 이동할지를 4로 나눈 값으로 나타냅니다. 예를 들어 기본값인 `512`는 ADC의 풀스케일 입력(+10V)이 이미지를 오른쪽으로 2048픽셀 이동시킴을 의미합니다. Offset 항은 그대로 픽셀 단위입니다. 예를 들어 값 `10`을 지정하면 위의 +10V ADC 입력이 이미지를 1048픽셀 대신 2058픽셀 이동시키게 됩니다. 이러한 gain과 offset은 부호 있는 16비트 값(signed 16-bit values)으로 구현됩니다.

### 관련 항목 (See also)

`EnablePropixxGcdShift`, `EnablePropixxGcdShiftHardware`, `EnableGcdShiftHardwareBridge`, `SetGcdShiftHardwareMode`
