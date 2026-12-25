# PsychHID('ReceiveReportsStop') — HID 리포트 수신 멈추기

- 원문: https://psychtoolbox.org/docs/PsychHID-ReceiveReportsStop
- 확인 날짜: 2026-12-23
- 번역 범위: 전문 (짧은 문서라 핵심 전부)

```matlab
err = PsychHID('ReceiveReportsStop', deviceNumber)
```

지정한 USB HID 장치에서 리포트를 받고 저장하는 일을 멈춰요.

ReceiveReports를 호출하면 그 장치의 수신 리포트에 대한 콜백이 (영구히) 켜지고, 이 장치의 추가 리포트 수집을 멈추려면 ReceiveReportsStop을 호출해요. 수집을 다시 시작하려면 ReceiveReports를 다시 호출하면 돼요. 받은 리포트를 전부 가져오고 PsychHID의 내부 저장소를 비우려면 GiveMeReports를 호출해요.

`deviceNumber`는 대상 장치를 지정해요. 반환값 `err.n`은 성공하면 0, 실패하면 0이 아닌 오류 코드이고, `err.name`과 `err.description`에 설명이 들어 있어요.

## 같이 보기
SetReport, ReceiveReports, GiveMeReports
