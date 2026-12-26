# PsychHID('KbTriggerWait') — 트리거 키 누름 기다리기 (직접 호출 금지)

- 원문: https://psychtoolbox.org/docs/PsychHID-KbTriggerWait
- 확인 날짜: 2026-12-23
- 번역 범위: 전문 (짧은 문서라 핵심 전부)

```matlab
secs = PsychHID('KbTriggerWait', KeysUsage, [deviceNumber])
```

키보드, 키패드, 또는 버튼이 있는 그 밖의 HID 장치를 스캔해 트리거 키 누름을 기다려요.

주의: 이 함수는 직접 호출하면 안 돼요. 대신 KbTriggerWait()를 쓰세요.

기본값으로는 첫 키보드 장치(장치 번호가 가장 낮은 것)를 스캔해요. 키보드를 못 찾으면 첫 키패드 장치를, 그다음에는 마우스 같은 다른 장치를 스캔해요. 원하면 어떤 키보드나 HID 장치든 `deviceNumber`로 지정할 수 있어요.

`KeysUsage` 인자는 OS/X에서는 기다릴 단일 키의 키 코드를 지정해야 해요. Linux와 Windows에서는 `KeysUsage`가 트리거 키 코드의 벡터일 수 있고, 벡터의 키 중 최소 하나가 눌리면 바로 대기가 끝나요.

MS-Windows XP 이상에서는 현재 서로 다른 키보드와 마우스를 따로 열거할 수 없어서, 키보드와 마우스에 대해서는 `deviceNumber` 인자가 대체로 쓸모가 없어요. 보통은 시스템 키보드나 마우스만 확인할 수 있어요.

OSX: 이 함수는 지원되지 않아요. 대신 KbTriggerWait()를 써야 해요.

## 같이 보기
원문에 같이 보기 항목이 없어요. 본문에서 KbTriggerWait()를 쓰라고 안내해요.
