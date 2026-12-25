# PsychHID('KbCheck') — HID 장치 키 상태 스캔 (저수준)

- 원문: https://psychtoolbox.org/docs/PsychHID-KbCheck
- 확인 날짜: 2026-12-23
- 번역 범위: 전문 (짧은 문서라 핵심 전부)

```matlab
[keyIsDown, secs, keyCode] = PsychHID('KbCheck' [, deviceNumber][, scanList])
```

키보드·키패드·버튼이 있는 다른 HID 장치를 스캔해, 각 키의 상태를 나타내는 논리값 벡터를 반환해요.

기본으로는 운영체제 의존 휴리스틱으로 정해지는 기본 키보드 장치를 스캔해요. 키보드를 못 찾으면 첫 번째 키패드 장치를, 그다음에는 마우스 같은 다른 장치를 스캔해요. 선택 인자로 아무 키보드나 HID 장치의 `deviceNumber`를 지정할 수도 있어요.

HID 장치의 최대 256개 키를 전부 확인하는 일은 시간이 걸려 최신 하드웨어에서도 쉽게 1msec까지 걸릴 수 있어요. 선택 인자 `scanList`를 주면 스캔을 256개 키의 부분집합으로 제한할 수 있어요. `scanList`는 double 256개짜리 벡터여야 하고, i번째 원소가 i번째 키에 대응해요. 0이면 그 키는 스캔에서 무시하고, 0이 아닌 양수면 스캔해요.

PsychHID('KbCheck')는 OS 9 Psychtoolbox가 제공하던 KbCheck 명령을 구현한 거예요. Psychtoolbox-3의 KbCheck가 정의돼 있고 내부에서 PsychHID('KbCheck')를 호출하므로, 아주 좋은 이유가 있고 뭘 하는지 정확히 아는 경우가 아니면 PsychHID('KbCheck')를 직접 호출하지 말고 항상 KbCheck를 쓰라고 해요.
