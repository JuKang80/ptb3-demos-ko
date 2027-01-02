# PsychHID('GetReport') — USB HID 리포트 가져오기

> 📘 원문 번역본: [PsychHID('GetReport') — 원문 충실 번역](../../docs-full-ko/PsychHardware/PsychHID-GetReport.md)

지정한 USB HID 장치에서 입력(input) 또는 기능(feature) 리포트를 읽어 `uint8` 벡터로 반환합니다.

## 자주 쓰는 예시

```matlab
[report, err] = PsychHID('GetReport', deviceIndex, 1, 0, 64);
if err.n == 0 && err.reportLength >= 0
    disp(report);
end
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `deviceNumber` | 대상 USB HID 장치 번호 | 필수 |
| `reportType` | 리포트 유형(`1`=input, `3`=feature, `0`=인자를 그대로 반환) | 필수 |
| `reportID` | 리포트 ID(`0` 또는 주제를 지정하는 `1`~`255` 정수) | 필수 |
| `reportBytes` | 가져올 리포트의 최대 바이트 수 | 필수 |
| `report`, `err` *(반환)* | 수신 데이터 `uint8` 벡터 / 오류 구조체(`err.n`, `err.name`, `err.description`, `err.reportLength`) | — |

## 주의할 점

- 리포트를 받지 못했을 때와 길이 0인 리포트를 받았을 때 모두 `report`가 빈 행렬이 되므로, `err.reportLength`(`-1`=미수신, `>=0`=수신 바이트 수)로 구분합니다.
- 장치가 `reportID`를 쓰면 `report`의 첫 바이트가 `reportID`가 되며, 호출 시 해당 장치의 리포트 수신 콜백이 켜지므로 더 이상 불필요하면 `PsychHID('ReceiveReportsStop')`으로 끕니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychHID-GetReport](https://psychtoolbox.org/docs/PsychHID-GetReport) · 확인: 2026-12-23 · 관련: [PsychHID](PsychHID.md), [PsychHID('SetReport')](PsychHID-SetReport.md), [PsychHID('ReceiveReports')](PsychHID-ReceiveReports.md), [PsychHID('ReceiveReportsStop')](PsychHID-ReceiveReportsStop.md), [PsychHID('GiveMeReports')](PsychHID-GiveMeReports.md)</sub>
