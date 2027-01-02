# PsychHID('SetReport') — USB HID 리포트 보내기

> 📘 원문 번역본: [PsychHID('SetReport') — 원문 충실 번역](../../docs-full-ko/PsychHardware/PsychHID-SetReport.md)

지정한 USB HID 장치로 출력(output) 또는 기능(feature) 리포트를 전송합니다.

## 자주 쓰는 예시

```matlab
payload = uint8([0, 1, 0, 0]);   % reportID용 첫 바이트 확보
err = PsychHID('SetReport', deviceIndex, 2, 1, payload);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `deviceNumber` | 대상 USB HID 장치 번호 | 필수 |
| `reportType` | 리포트 유형(`2`=output, `3`=feature, `0`=인자를 그대로 반환) | 필수 |
| `reportID` | 리포트 ID(`0` 또는 주제를 지정하는 `1`~`255` 정수) | 필수 |
| `report` | 전체 바이트 수가 맞는 `char` 또는 8/16/32/64비트 정수 배열 | 필수 |
| `err` *(반환)* | 오류 구조체(`err.n`=`0` 성공, `err.name`, `err.description`) | — |

## 주의할 점

- `reportID`가 `0`이 아니면 `report`의 첫 번째 바이트가 해당 `reportID` 값으로 덮어쓰입니다. 실제 데이터가 잘리지 않도록 선행 1바이트를 미리 비워 두어야 합니다.
- `reportID`가 `0`이면 첫 바이트 변형 없이 `report` 배열이 그대로 전송됩니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychHID-SetReport](https://psychtoolbox.org/docs/PsychHID-SetReport) · 확인: 2026-12-23 · 관련: [PsychHID](PsychHID.md), [PsychHID('GetReport')](PsychHID-GetReport.md), [PsychHID('ReceiveReports')](PsychHID-ReceiveReports.md)</sub>
