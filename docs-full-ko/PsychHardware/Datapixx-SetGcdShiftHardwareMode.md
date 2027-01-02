# Datapixx('SetGcdShiftHardwareMode') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Datapixx-SetGcdShiftHardwareMode
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Datapixx('SetGcdShiftHardwareMode') — 하드웨어 브리지 모드 정하기](../../docs/PsychHardware/Datapixx-SetGcdShiftHardwareMode.md)

---

##### Psychtoolbox > Datapixx.{mex*} 하위 함수

```matlab
Datapixx('SetGcdShiftHardwareMode', mode);
```

비디오 신호를 통해 PROPixx로 정보를 전송하기 위한 PROPixx 컨트롤러 모드를 설정합니다. `mode`는 다음 값 중 하나를 가질 수 있습니다.

- `0`: X와 Y를 `0`으로 강제 설정합니다.
- `1`: X와 Y는 `ADC0`/`1`에서 입력되는 부호 있는 16비트 숫자(signed 16-bit numbers)입니다.
- `2`: X와 Y는 `DIN11:00` 및 `DIN23:12`에서 입력되는 부호 있는 12비트 숫자(signed 12-bit numbers)입니다.

### 관련 항목 (See also)

`SetGcdShiftHardwareMode`
