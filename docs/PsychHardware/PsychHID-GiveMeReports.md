# PsychHID('GiveMeReports') — 저장된 HID 리포트 꺼내기

- 원문: https://psychtoolbox.org/docs/PsychHID-GiveMeReports
- 확인 날짜: 2026-12-23
- 번역 범위: 전문 (짧은 문서라 핵심 전부)

```matlab
[reports, err] = PsychHID('GiveMeReports', deviceNumber, [reportBytes])
```

연결된 USB HID 장치에서 저장해 둔 리포트를 전부 출력 인자로 반환해요. `deviceNumber`는 대상 장치를 지정해요.

선택 인자 `reportBytes`를 주면 각 리포트의 최대 길이를 제한해요. 필요하면 리포트가 짧아지지만 길어지지는 않아요. 펌웨어가 유효 데이터보다 긴 고정 길이 리포트를 고집할 때, 요청한 데이터만 담은 리포트를 받을 수 있게 하는 기능이에요.

원문은 이 설명의 여는 괄호를 닫지 않은 채 다음 문단으로 넘어가요.
[역주] 원문 괄호 표기 누락이에요. 뜻에는 영향이 없어요.

`reports`는 리포트마다 구조체가 하나씩 든 구조체 배열이에요. `reports(i).report`는 받은 리포트 데이터를 담은 uint8 벡터예요. 장치가 reportID를 쓰면 첫 바이트가 reportID이고 뒤 바이트에 실제 데이터가 들어 있어요. 그렇지 않으면(reportID==0) 받은 데이터가 첫 바이트부터 시작해요.

`reports(i).device`는 장치 번호예요. `reports(i).time`은 시스템에서 리포트를 받은 GetSecs 시각인데, 하드웨어 자체가 리포트를 받은 시각은 아니므로 쓸모가 제한적이고 신뢰할 수 없는 값으로 봐야 해요.

반환값 `err.n`은 성공하면 0, 실패하면 0이 아닌 오류 코드이고, `err.name`과 `err.description`에 설명이 들어 있어요.

## 같이 보기
SetReport, GetReport, ReceiveReports, ReceiveReportsStop, GiveMeReports
