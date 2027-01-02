# PsychHID('ReceiveReports') — HID 리포트 수신·내부 저장 시작

> 📘 원문 번역본: [PsychHID('ReceiveReports') — 원문 충실 번역](../../docs-full-ko/PsychHardware/PsychHID-ReceiveReports.md)

지정한 USB HID 장치에서 들어오는 리포트를 받아 `PsychHID` 내부 버퍼에 저장하도록 콜백을 활성화하고, OS 버퍼의 대기 리포트를 가져옵니다.

## 자주 쓰는 예시

```matlab
opts.maxReports = 10000;
opts.secs = 0.010;
err = PsychHID('ReceiveReports', deviceIndex, opts);
[reports, err] = PsychHID('GiveMeReports', deviceIndex);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `deviceNumber` | 대상 USB HID 장치 번호 | 필수 |
| `options` | 수신 설정 구조체(`.print=0`, `.printCrashers=0`, `.consistencyChecks=0`, `.maxReports=10000`, `.maxReportSize=65` 최대 `8192`, `.secs=0.010`) | 이전 지속값 또는 초기 기본값 |
| `err` *(반환)* | 오류 구조체(`err.n`=`0` 성공, `err.name`, `err.description`) | — |

## 주의할 점

- OS 버퍼는 크기가 작아 넘치면 오래된 리포트를 버리며, `ReceiveReports`나 `GetReport`를 호출하는 동안에만 리포트가 OS에서 `PsychHID`로 넘어옵니다. 손실을 막으려면 `ReceiveReports`를 자주 호출하고 내부 저장소가 차기 전에 `PsychHID('GiveMeReports')`로 비워야 합니다.
- 한 번 켜진 수신 콜백은 유지되므로 수집을 끝낼 때 `PsychHID('ReceiveReportsStop', deviceNumber)`를 호출합니다.
- `options.consistencyChecks = 1`은 실행 시간이 매우 오래 걸리므로 디버깅 시에만 켜며, 일반적인 HID 리포트는 `64`바이트 + `reportID` `1`바이트로 `maxReportSize = 65`면 충분합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychHID-ReceiveReports](https://psychtoolbox.org/docs/PsychHID-ReceiveReports) · 확인: 2026-12-23 · 관련: [PsychHID](PsychHID.md), [PsychHID('ReceiveReportsStop')](PsychHID-ReceiveReportsStop.md), [PsychHID('GiveMeReports')](PsychHID-GiveMeReports.md), [PsychHID('GetReport')](PsychHID-GetReport.md), [PsychHID('SetReport')](PsychHID-SetReport.md)</sub>
