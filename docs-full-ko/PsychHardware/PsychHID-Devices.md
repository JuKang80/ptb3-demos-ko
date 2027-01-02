# PsychHID('Devices') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/PsychHID-Devices
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [PsychHID('Devices') — 연결된 USB HID 장치 목록 조회](../../docs/PsychHardware/PsychHID-Devices.md)

---

##### Psychtoolbox > PsychHID.{mex*} 하위 함수

```matlab
devices = PsychHID('Devices' [, deviceClass])
```

연결된 각 USB HID 장치를 설명하는 구조체 배열을 반환합니다.

`deviceClass`는 선택적으로 입력 장치의 클래스를 지정해 필터링합니다. 모든 운영체제에서 지원되는 것은 아니며, 지원하지 않는 시스템에서는 별도 경고 없이 무시됩니다. Linux에서는 다음 입력 장치 클래스를 선택할 수 있습니다.
- `1` = `MasterPointer`
- `2` = `MasterKeyboard`
- `3` = `SlavePointer`
- `4` = `SlaveKeyboard`
- `5` = Floating slave device

`deviceClass`에 `-1`을 지정하면 키보드 큐(keyboard queue)용 기본 키보드 장치의 숫자 `deviceIndex`를 반환합니다.

모든 운영체제에서 모든 장치 속성이 반환되는 것은 아닙니다. 반환된 구조체의 속성 값이 `0`, 빈 값(empty), 또는 `-1`이면 해당 정보를 가져올 수 없음을 의미할 수 있습니다.

### 참고 항목
