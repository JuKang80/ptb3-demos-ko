# Datapixx('SelectDevice') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Datapixx-SelectDevice
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Datapixx('SelectDevice') — 대상 VPixx 장치 선택](../../docs/PsychHardware/Datapixx-SelectDevice.md)

---

##### Psychtoolbox > Datapixx.{mex*} 하위 함수

```matlab
selectedDevice = Datapixx('SelectDevice' [, deviceType=-1] [, deviceName]);
```

이후 작업에 사용할 특정 `VPixx` 하드웨어 장치를 선택합니다. 실험 시스템에 여러 대의 `VPixx` 하드웨어 장치(예: `PROPixx`와 `PROPixx` 컨트롤러)가 포함되어 있는 경우, 이 명령을 사용하여 이후 작업의 대상으로 삼을 장치를 지정할 수 있습니다.

- `deviceType`: 다음 값 중 하나를 사용할 수 있습니다.
  - `-1`: 라이브러리가 적절한 장치에서 동작하도록 자동으로 시도합니다(기본값).
  - `1`: `DATAPixx` CRT 드라이버에서 동작합니다.
  - `2`: `VIEWPixx`에서 동작합니다.
  - `3`: `PROPixx` 컨트롤러(PROPixx Controller)에서 동작합니다.
  - `4`: `PROPixx` 프로젝터(PROPixx Projector)에서 동작합니다.
  - `5`: `DATAPixx2`에서 동작합니다.
  - `6`: `TRACKPixx`에서 동작합니다.

실험 시스템에 동일한 유형의 장치가 여러 대 포함되어 있는 경우, `deviceName`을 사용하여 특정 이름이 부여된 장치를 대상으로 지정할 수 있습니다. 개별 장치에 고유한 이름을 할당하는 방법은 `support@vpixx.com`으로 문의하십시오.

### 관련 항목 (See also)

`Open`
