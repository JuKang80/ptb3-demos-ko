# PsychHID('ReceiveReports') — HID 리포트 수신·내부 저장 시작

- 원문: https://psychtoolbox.org/docs/PsychHID-ReceiveReports
- 확인 날짜: 2026-12-23
- 번역 범위: 핵심 발췌·설명 재구성

```matlab
err = PsychHID('ReceiveReports', deviceNumber [, options])
```

지정한 USB HID 장치에서 오는 리포트를 받아 PsychHID 내부에 저장해요. 멈추지 않으면 계속 받아요.

일부 매개변수는 지속(persistent)돼요. 값을 명시하지 않으면 지난번 값을 유지하고, PsychHID를 CLEAR한 뒤 처음 호출할 때 적용되는 초기 기본값이 있어요. 지속되지 않는 매개변수는 호출할 때마다 고정 기본값이 적용돼요. 어떤 옵션이 어느 쪽인지는 원문이 항목별로 구분해 적지 않아 미확인이에요.

반환값 `err.n`은 성공하면 0, 실패하면 0이 아닌 오류 코드이고, `err.name`과 `err.description`에 설명이 들어 있어요. `deviceNumber`는 대상 장치를 지정해요.

## options

- `options.print` = 1(초기 기본값 0): 콜백 루틴이 리포트를 받을 때마다 요약 진단 출력을 켜요.
- `options.printCrashers` = 1(초기 기본값 0): 콜백 소스 생성과 CFRunLoop 추가에 대한 진단 출력을 켜요.
- `options.consistencyChecks` = 1(초기 기본값 0): 모든 리포트 구조체의 일관성 진단 출력을 켜요. 시간이 아주 많이 걸려요.
- `options.maxReports`(초기 기본값 10000): 해당 장치용으로 최소 이 개수만큼의 리포트 공간을 확보해요.
- `options.maxReportSize`(초기 기본값 65): 리포트당 확보할 바이트 수예요. 대부분 HID 장치는 64바이트를 넘는 리포트를 보내지 않아 reportID용 1바이트를 더한 65바이트면 보통 충분하고, 필요하면 8192바이트까지 늘릴 수 있어요. 그보다 더 필요하면 뭔가 잘못하고 있을 가능성이 크니 연락하라고 해요. 메모리가 아주 빠듯하면 65보다 작게 잡을 수도 있어요.
- `options.secs`(초기 기본값 0.010초): 활성화된 모든 HID 장치에서 받은 리포트를 이 함수가 처리하도록 허용하는 시간이에요.

운영체제는 'ReceiveReports'나 'GetReport'를 처음 호출한 뒤부터 계속 리포트를 받지만 버퍼 용량이 작아, 가득 차면 가장 오래된 리포트를 버려요. PsychHID가 요청할 때 운영체제가 리포트를 PsychHID로 넘기므로(ReceiveReports가 아직 활성인 모든 장치 대상), 리포트는 ReceiveReports나 GetReport를 호출하는 동안에만 운영체제에서 넘어와요. 그래서 리포트를 잃지 않으려면 ReceiveReports를 자주 호출해야 하고, 한 번의 호출로 여러 장치의 리포트를 받을 수 있어요.

원문은 이 대목에서 "the OS tranfers reports"라고 적어요.
[역주] "transfers"의 오타로 보여요. 또 바로 뒤 문장의 GetReport 링크 표기가 깨져 있어요.

ReceiveReports를 호출하면 그 장치의 수신 리포트에 대한 콜백이 (영구히) 켜져요. 수집을 멈추려면 ReceiveReportsStop을 호출하고, 다시 시작하려면 ReceiveReports를 다시 호출해요. 받은 리포트를 전부 가져오고 내부 저장소를 비우려면 GiveMeReports를 호출해요. PsychHID는 `options.maxReports`개까지 보관하고, 공간이 없으면 새로 들어오는 리포트를 버리므로, 오래 수집할 때는 저장소가 차기 전에 GiveMeReports를 주기적으로 호출해 비워야 해요.

## 배경

PsychHID는 PMD-1208FS를 지원하려고 HID 리포트 송수신 명령을 추가해 확장됐고, 다른 HID 규격 USB 장치에서도 동작할 가능성이 커요. PMD-1208FS 전용 프로그래밍은 전부 Daq Toolbox의 MATLAB M 파일에 있고, 운영체제별로 다른 부분은 (바라건대) 전부 PsychHID 안에 있어요. PsychHID는 HID 규격을 따르는 범용 구현이지만 주로 PMD-1208FS와 키보드·마우스·게임패드로 테스트했으므로, 새 장치를 붙이는 일은 모험이 될 수 있어요.

## 같이 보기
SetReport, ReceiveReportsStop, GiveMeReports
