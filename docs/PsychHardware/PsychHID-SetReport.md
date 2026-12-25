# PsychHID('SetReport') — HID 리포트 보내기

- 원문: https://psychtoolbox.org/docs/PsychHID-SetReport
- 확인 날짜: 2026-12-23
- 번역 범위: 전문 (짧은 문서라 핵심 전부)

```matlab
err = PsychHID('SetReport', deviceNumber, reportType, reportID, report)
```

연결된 USB HID 장치에 리포트를 보내요. `deviceNumber`는 대상 장치를 지정해요.

`reportType`은 2=output, 3=feature예요(0이면 인자를 그대로 되돌려 줘요).

`reportID`는 0이거나, 아날로그 읽기·디지털 읽기·아날로그 쓰기 같은 주제를 지정하는 1~255 범위의 정수예요. 0이 아닌 reportID를 주면 `report`의 첫 바이트가 그 reportID로 덮어써져요. 실제 리포트 데이터가 손상되지 않도록 reportID용 선행 바이트 공간을 비워 둬야 해요. reportID가 0이면 `report`가 첫 바이트에 대한 특별 처리 없이 그대로 전송돼요.

`report`는 올바른 전체 바이트 수를 담은 char 또는 정수(8·16·32·64비트, 부호 있음/없음) 배열이어야 해요.

반환값 `err.n`은 성공하면 0, 실패하면 0이 아닌 오류 코드이고, `err.name`과 `err.description`에 설명이 들어 있어요.

## 같이 보기
GetReport
