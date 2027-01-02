# PsychHID('CalibratedState') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/PsychHID-CalibratedState
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [PsychHID('CalibratedState') — 보정된 HID 요소 상태 조회](../../docs/PsychHardware/PsychHID-CalibratedState.md)

---

##### Psychtoolbox > PsychHID.{mex*} 하위 함수

지정한 장치의 지정한 요소에 대한 보정된 즉시 상태(calibrated immediate state)를 반환합니다. 요소의 상태에는 공칭 범위(nominal range)와 실제 범위(actual range)가 모두 있습니다. 조이스틱이나 기타 회전형 요소의 경우, 실제로 보고되는 상태 값의 범위가 공칭 범위보다 작습니다. HID 드라이버는 해당 요소가 보고한 최극단 값을 `PsychHID('Elements')`가 반환하는 요소 구조체의 `calMin` 및 `calMax` 필드에 저장합니다. `'RawState'`가 반환하는 실제 상태 값은 `calMin`과 `calMax`를 이용해 스케일링된 뒤 `'CalibratedState'`로 반환됩니다. `'CalibratedState'`를 호출하기 전에 장치 요소를 양쪽 끝(극단)까지 움직여 `calMin`과 `calMax`에 실제 최댓값과 최솟값이 저장되도록 하십시오.

### 참고 항목
