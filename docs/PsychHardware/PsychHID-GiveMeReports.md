# PsychHID('GiveMeReports') — 저장된 HID 리포트 꺼내기

> 📘 원문 번역본: [PsychHID('GiveMeReports') — 원문 충실 번역](../../docs-full-ko/PsychHardware/PsychHID-GiveMeReports.md)

`PsychHID('ReceiveReports')`로 내부 저장소에 모아 둔 USB HID 장치 리포트를 모두 꺼내 구조체 배열로 반환하고 내부 저장소를 비웁니다.

## 자주 쓰는 예시

```matlab
[reports, err] = PsychHID('GiveMeReports', deviceIndex);
if err.n == 0 && ~isempty(reports)
    firstPayload = reports(1).report;
end
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `deviceNumber` | 대상 USB HID 장치 번호 | 필수 |
| `reportBytes` | 각 리포트의 최대 길이 제한(바이트; 고정 길이 패딩을 잘라낼 때 사용) | 수신된 전체 길이 반환 |
| `reports` *(반환)* | 리포트별 구조체 배열(`.report` `uint8` 벡터, `.device` 장치 번호, `.time` 시스템 수신 시각) | — |
| `err` *(반환)* | 오류 구조체(`err.n`=`0` 성공, `err.name`, `err.description`) | — |

## 주의할 점

- `reports(i).time`은 하드웨어 자체가 리포트를 받은 시각이 아니라 OS에서 꺼낸 `GetSecs` 시각이므로 정밀 타이밍 기준으로는 사용하지 않습니다.
- 장치가 `reportID`를 쓰면 `reports(i).report`의 첫 바이트가 `reportID`이고 뒤 바이트가 실제 데이터입니다(`reportID==0`이면 첫 바이트부터 데이터).
- 오래 데이터를 수집할 때는 내부 저장소(`maxReports`)가 가득 차 새 리포트가 버려지기 전에 주기적으로 호출해 비워야 합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychHID-GiveMeReports](https://psychtoolbox.org/docs/PsychHID-GiveMeReports) · 확인: 2026-12-23 · 관련: [PsychHID](PsychHID.md), [PsychHID('ReceiveReports')](PsychHID-ReceiveReports.md), [PsychHID('ReceiveReportsStop')](PsychHID-ReceiveReportsStop.md), [PsychHID('GetReport')](PsychHID-GetReport.md), [PsychHID('SetReport')](PsychHID-SetReport.md)</sub>
