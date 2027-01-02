# PsychHID('GetReport') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/PsychHID-GetReport
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [PsychHID('GetReport') — USB HID 리포트 가져오기](../../docs/PsychHardware/PsychHID-GetReport.md)

---

##### Psychtoolbox > PsychHID.{mex*} 하위 함수

```matlab
[report, err] = PsychHID('GetReport', deviceNumber, reportType, reportID, reportBytes)
```

연결된 USB HID 장치에서 리포트(report)를 가져옵니다.

- `deviceNumber`: 대상 장치를 지정합니다.
- `reportType`: `1` = 입력(input), `3` = 기능(feature)입니다(`0`을 지정하면 인자를 그대로 되돌려 출력합니다).
- `reportID`: `0` 또는 주제를 지정하는 정수(`1`~`255`, 예: 아날로그 읽기, 디지털 읽기, 아날로그 쓰기 등)입니다.
- `reportBytes`: 가져올 리포트의 최대 크기(바이트 단위)입니다.
- `report`: 가져온 리포트 데이터가 담긴 `uint8` 벡터입니다. 장치가 이 리포트에 `reportID`를 사용하는 경우 리포트의 첫 번째 바이트가 `reportID`가 되며, 그렇지 않으면 첫 번째 바이트부터 곧바로 가져온 리포트의 첫 바이트가 됩니다.
- `err`: 반환된 `err.n`은 성공 시 `0`이며, 실패 시 0이 아닌 오류 코드가 반환됩니다. 오류의 상세 내용은 `err.name`과 `err.description`에 설명됩니다. 아무것도 수신되지 않았을 때 `report`는 빈 행렬이 됩니다. 다만 일부 장치는 길이가 0인 리포트를 보낼 수도 있으며, 이 경우에도 `report`는 빈 행렬이 됩니다. 이 모호함을 해소하기 위해, 수신된 리포트가 없을 때는 `err.reportLength`가 `-1`이 되고, 리포트를 수신했을 때는 바이트 단위의 리포트 길이가 반환됩니다.

새로운 `deviceNumber`를 사용할 때마다 `PsychHID:GetReport`는 해당 장치에서 들어오는 리포트에 대한 콜백(callback)을 활성화합니다. 여러 장치를 사용하면 진단 출력(diagnostic printout)에 표시되는 것처럼 모든 장치의 리포트가 콜백을 발생시킵니다. 더 이상 필요 없는 콜백은 `ReceiveReportsStop`을 호출해 비활성화할 수 있으며, 이를 통해 연산 시간을 절약할 수 있습니다.

### 참고 항목

`SetReport`, `ReceiveReports`, `ReceiveReportsStop`, `GiveMeReports`
