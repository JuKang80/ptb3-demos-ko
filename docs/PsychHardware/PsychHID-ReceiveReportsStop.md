# PsychHID('ReceiveReportsStop') — HID 리포트 수신 중단

> 📘 원문 번역본: [PsychHID('ReceiveReportsStop') — 원문 충실 번역](../../docs-full-ko/PsychHardware/PsychHID-ReceiveReportsStop.md)

지정한 USB HID 장치에 활성화되어 있는 리포트 수신·저장 콜백을 중지합니다.

## 자주 쓰는 예시

```matlab
err = PsychHID('ReceiveReportsStop', deviceIndex);
[reports, err] = PsychHID('GiveMeReports', deviceIndex);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `deviceNumber` | 리포트 수집을 중지할 USB HID 장치 번호 | 필수 |
| `err` *(반환)* | 오류 구조체(`err.n`=`0` 성공, `err.name`, `err.description`) | — |

## 주의할 점

- 수집을 재개하려면 `PsychHID('ReceiveReports', deviceNumber)`를 다시 호출합니다.
- 중단 시점까지 내부 저장소에 모인 리포트는 `PsychHID('GiveMeReports', deviceNumber)`로 꺼내 비울 수 있습니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychHID-ReceiveReportsStop](https://psychtoolbox.org/docs/PsychHID-ReceiveReportsStop) · 확인: 2026-12-23 · 관련: [PsychHID](PsychHID.md), [PsychHID('ReceiveReports')](PsychHID-ReceiveReports.md), [PsychHID('GiveMeReports')](PsychHID-GiveMeReports.md), [PsychHID('SetReport')](PsychHID-SetReport.md)</sub>
