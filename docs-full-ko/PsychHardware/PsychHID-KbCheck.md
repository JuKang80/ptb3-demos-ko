# PsychHID('KbCheck') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/PsychHID-KbCheck
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [PsychHID('KbCheck') — 저수준 HID 키 상태 스캔](../../docs/PsychHardware/PsychHID-KbCheck.md)

---

##### Psychtoolbox > PsychHID.{mex*} 하위 함수

```matlab
[keyIsDown, secs, keyCode] = PsychHID('KbCheck' [, deviceNumber][, scanList])
```

키보드, 키패드 또는 버튼이 있는 기타 HID 장치를 스캔하여 각 키의 상태를 나타내는 논리값(logical) 벡터를 반환합니다.

기본적으로는 운영체제별 휴리스틱(heuristic)에 따라 결정된 기본 키보드 장치를 스캔합니다. 키보드를 찾지 못하면 첫 번째 키패드 장치를 스캔하며, 그다음으로 마우스 등의 다른 장치를 스캔합니다. 선택적으로 임의의 키보드나 HID 장치의 `deviceNumber`를 지정할 수 있습니다.

HID 장치의 잠재적 256개 키를 모두 확인하는 작업은 시간이 걸리며 최신 하드웨어에서도 최대 1 msec까지 쉽게 소요될 수 있으므로, 선택적 인자인 `scanList`를 전달해 스캔 대상을 256개 키 중 일부로 제한할 수 있습니다. `scanList`는 256개의 double 값으로 이루어진 벡터여야 하며, `i`번째 원소가 `i`번째 키에 대응합니다. 값이 `0`이면 스캔 시 해당 키를 무시하고, 0이 아닌 양수이면 해당 키를 스캔합니다.

`PsychHID('KbCheck')`는 OS 9용 Psychtoolbox에서 제공되던 `KbCheck` 명령을 구현합니다. Psychtoolbox-3에서는 `KbCheck`가 정의되어 있으며 내부적으로 `PsychHID('KbCheck')`를 호출합니다. 아주 타당한 이유가 있고 동작 방식을 정확히 이해하고 있는 경우가 아니라면, `PsychHID('KbCheck')`를 직접 호출하지 말고 항상 `KbCheck`를 사용하십시오.

### 참고 항목
