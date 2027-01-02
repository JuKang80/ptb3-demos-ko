# PsychHID('GiveMeReports') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/PsychHID-GiveMeReports
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [PsychHID('GiveMeReports') — 저장된 HID 리포트 꺼내기](../../docs/PsychHardware/PsychHID-GiveMeReports.md)

---

##### Psychtoolbox > PsychHID.{mex*} 하위 함수

```matlab
[reports, err] = PsychHID('GiveMeReports', deviceNumber [, reportBytes])
```

연결된 USB HID 장치에서 저장된 모든 리포트(report)를 출력 인자로 반환합니다.

- `deviceNumber`: 대상 장치를 지정합니다.
- `reportBytes`(선택): 지정하면 각 리포트의 최대 길이를 제한합니다. 필요할 경우 리포트 길이가 잘려 짧아질 수 있지만, 길어지지는 않습니다. (펌웨어가 유효 데이터보다 긴 고정 길이 리포트만 제공하려 할 때, 요청한 데이터만 담은 리포트를 받아 볼 수 있게 해 주는 기능입니다.)
- `reports`: 각 리포트마다 하나의 구조체를 갖는 구조체 배열입니다.
  - `reports(i).report`: 수신된 리포트 데이터가 담긴 `uint8` 벡터입니다. 장치가 `reportID`를 사용하는 경우 리포트의 첫 번째 바이트가 `reportID`이고, 이어지는 바이트들에 실제 수신된 리포트 데이터가 담깁니다. 그렇지 않은 경우(`reportID == 0`)에는 `reports(i).report`의 첫 번째 바이트부터 곧바로 수신된 데이터가 시작됩니다.
  - `reports(i).device`: 해당 장치의 장치 번호입니다.
  - `reports(i).time`: 시스템으로부터 리포트를 수신한 시점의 `GetSecs` 시각입니다. 이는 하드웨어 자체가 리포트를 수신한 시각이 **아니므로** 활용도가 제한적이며 신뢰할 수 없는 값으로 간주해야 합니다.
- `err`: 반환된 `err.n`은 성공 시 `0`이며, 실패 시 0이 아닌 오류 코드가 반환됩니다. 오류의 상세 내용은 `err.name`과 `err.description`에 설명됩니다.

### 참고 항목

`SetReport`, `GetReport`, `ReceiveReports`, `ReceiveReportsStop`, `GiveMeReports`
