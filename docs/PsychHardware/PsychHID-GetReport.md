# PsychHID('GetReport') — HID 리포트 가져오기

- 원문: https://psychtoolbox.org/docs/PsychHID-GetReport
- 확인 날짜: 2026-12-23
- 번역 범위: 전문 (짧은 문서라 핵심 전부)

```matlab
[report, err] = PsychHID('GetReport', deviceNumber, reportType, reportID, reportBytes)
```

연결된 USB HID 장치에서 리포트를 가져와요. `deviceNumber`는 대상 장치를 지정해요. `reportType`은 1=input, 3=feature예요(0이면 인자를 그대로 되돌려 줘요).

`reportID`는 0이거나, 아날로그 읽기·디지털 읽기·아날로그 쓰기 같은 주제를 지정하는 1~255 범위의 정수예요. `reportBytes`는 가져올 리포트의 최대 크기(바이트)예요.

`report`는 가져온 리포트 데이터를 담은 uint8 벡터예요. 장치가 이 리포트에 reportID를 쓰면 첫 바이트가 reportID이고, 그렇지 않으면 첫 바이트부터가 가져온 리포트의 첫 바이트예요.

반환값 `err.n`은 성공하면 0, 실패하면 0이 아닌 오류 코드이고, `err.name`과 `err.description`에 설명이 들어 있어요. 아무것도 받지 못했으면 `report`는 빈 행렬이에요. 다만 일부 장치는 길이가 0인 리포트를 보낼 수 있고, 그 경우에도 `report`는 빈 행렬이 돼요. 이 모호함을 풀어 주는 `err.reportLength`는 리포트를 받지 못했으면 -1이고, 받았으면 리포트 길이(바이트)예요.

새 `deviceNumber`를 쓸 때마다 PsychHID('GetReport')는 그 장치의 수신 리포트에 대한 콜백을 켜요. 장치를 많이 쓰면 모든 장치의 리포트가 콜백을 일으키며, 이는 진단 출력에 문서화돼 있어요. 더 이상 필요 없는 콜백은 ReceiveReportsStop을 호출해 끌 수 있고, 그러면 계산 시간을 아낄 수 있어요.

## 같이 보기
SetReport, ReceiveReports, ReceiveReportsStop, GiveMeReports
