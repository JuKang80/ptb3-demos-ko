# PsychHID('KbTriggerWait') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/PsychHID-KbTriggerWait
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [PsychHID('KbTriggerWait') — 저수준 트리거 키 대기(직접 호출 금지)](../../docs/PsychHardware/PsychHID-KbTriggerWait.md)

---

##### Psychtoolbox > PsychHID.{mex*} 하위 함수

```matlab
secs = PsychHID('KbTriggerWait', KeysUsage, [deviceNumber])
```

키보드, 키패드 또는 버튼이 있는 기타 HID 장치를 스캔하고 트리거 키 입력을 기다립니다.

**참고:** 이 함수는 직접 호출하지 마십시오. 대신 `KbTriggerWait()`를 사용해야 합니다.

기본적으로 첫 번째 키보드 장치(장치 번호가 가장 낮은 장치)를 스캔합니다. 키보드가 발견되지 않으면 첫 번째 키패드 장치를 스캔하고, 그다음으로 마우스 등 다른 장치를 스캔합니다. 선택적으로 원하는 키보드나 HID 장치의 `deviceNumber`를 지정할 수 있습니다.

`KeysUsage` 매개변수는 OS X에서 대기할 단일 키의 키 코드(keycode)를 지정해야 합니다. Linux와 Windows에서는 `KeysUsage`에 트리거 키 코드 벡터를 전달할 수 있으며, 벡터에 포함된 키 중 하나라도 눌리는 즉시 대기가 종료됩니다.

MS-Windows XP 이상에서는 현재 여러 키보드와 마우스를 개별적으로 열거할 수 없습니다. 따라서 키보드와 마우스에 대해 `deviceNumber` 인자는 대부분 쓸모가 없으며, 보통 시스템 키보드나 마우스만 확인할 수 있습니다.

**OSX:** 이 함수는 지원되지 않습니다. 대신 반드시 `KbTriggerWait()`를 사용해야 합니다.

### 참고
