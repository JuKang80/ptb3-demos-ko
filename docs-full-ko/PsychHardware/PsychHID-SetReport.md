# PsychHID('SetReport') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/PsychHID-SetReport
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [PsychHID('SetReport') — USB HID 리포트 보내기](../../docs/PsychHardware/PsychHID-SetReport.md)

---

##### Psychtoolbox > PsychHID.{mex*} 하위 함수

```matlab
err = PsychHID('SetReport', deviceNumber, reportType, reportID, report)
```

연결된 USB HID 장치로 리포트(report)를 보냅니다.

- `deviceNumber`: 대상 장치를 지정합니다.
- `reportType`: `2`=output(출력), `3`=feature(피처)입니다(`0`을 지정하면 인자만 그대로 에코(echo)합니다).
- `reportID`: `0`이거나 주제(예: 아날로그 읽기, 디지털 읽기, 아날로그 쓰기 등)를 지정하는 정수(`1`~`255`)입니다. 0이 아닌 `reportID`를 제공하면 `report`의 첫 번째 바이트가 이 `reportID`로 덮어씌워집니다. 실제 리포트 데이터가 손상되지 않도록 이를 고려하여 맨 앞에 `reportID`용 1바이트 공간을 비워 두어야 합니다. `reportID`가 `0`이면 첫 번째 바이트에 대한 특별한 처리 없이 `report`가 그대로 전송됩니다.
- `report`: 올바른 총 바이트 수를 담고 있는 `char` 또는 정수(부호 있음 또는 부호 없는 8비트, 16비트, 32비트, 64비트) 배열이어야 합니다.

반환값 `err.n`은 성공 시 `0`, 실패 시 0이 아닌 오류 코드이며, 구체적인 내용은 `err.name`과 `err.description`에 설명됩니다.

### 참고

`GetReport`
