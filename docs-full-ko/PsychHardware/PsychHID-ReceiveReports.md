# PsychHID('ReceiveReports') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/PsychHID-ReceiveReports
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [PsychHID('ReceiveReports') — HID 리포트 수신·내부 저장 시작](../../docs/PsychHardware/PsychHID-ReceiveReports.md)

---

##### Psychtoolbox > PsychHID.{mex*} 하위 함수

```matlab
err = PsychHID('ReceiveReports', deviceNumber [, options])
```

지정한 USB HID 장치로부터 모든 리포트(report)를 지금부터 계속해서(중단하지 않는 한 영구적으로) 수신하여 내부에 저장합니다.

일부 매개변수는 영속적(persistent)입니다. 값을 명시적으로 제공하지 않으면 마지막 호출 때 설정했던 값을 그대로 유지합니다. 이러한 매개변수는 `PsychHID`가 `clear`된 뒤 처음 호출될 때 적용되는 내장 초기 기본값을 갖습니다. 비영속적(non-persistent) 매개변수는 `PsychHID`를 호출할 때마다 적용되는 고정 기본값을 갖습니다.

반환값 `err.n`은 성공 시 `0`, 실패 시 0이 아닌 오류 코드이며, 구체적인 내용은 `err.name`과 `err.description`에 설명됩니다. `deviceNumber`는 대상 장치를 지정합니다.

- `options.print = 1`(초기 기본값 `0`): 콜백 루틴이 각 리포트를 수신할 때마다 요약 정보를 진단용으로 출력합니다.
- `options.printCrashers = 1`(초기 기본값 `0`): 콜백 소스의 생성과 `CFRunLoop`에 추가되는 과정을 진단용으로 출력합니다.
- `options.consistencyChecks = 1`(초기 기본값 `0`): 모든 리포트 구조체의 일관성 검사를 진단용으로 출력합니다. 시간이 매우 많이 소요됩니다.
- `options.maxReports`(초기 기본값 `10000`): 해당 장치에 대해 최소 이 개수만큼의 리포트를 저장할 공간을 할당합니다.
- `options.maxReportSize`(초기 기본값 `65`): 리포트당 이 크기만큼의 바이트를 할당합니다. 대부분의 HID 장치는 64바이트를 초과하는 HID 리포트를 보내지 않으므로 `reportID`용 추가 1바이트를 고려한 기본값 65바이트면 보통 충분합니다. 더 큰 크기가 필요하면 이 값을 최대 8192바이트까지 늘릴 수 있습니다. 그보다 더 큰 크기가 필요하다면 무언가 잘못 사용하고 있을 가능성이 크므로 개발팀에 문의하십시오. 메모리가 매우 부족한 상황이라면 65보다 작은 값을 쓰는 것도 합리적일 수 있습니다.
- `options.secs`(초기 기본값 `0.010`초): 활성화된 모든 HID 장치로부터 수신된 리포트를 이 함수가 처리하도록 허용하는 시간입니다.

운영체제는 `ReceiveReports` 또는 `GetReport`를 처음 호출한 이후부터 리포트를 항상 수신합니다. 운영체제는 작은 버퍼 용량을 가지며, 이 작은 버퍼가 가득 차면 가장 오래된 수신 리포트부터 버립니다. `PsychHID`가 요청하면 운영체제는 (`ReceiveReports`가 여전히 활성 상태인 모든 장치의) 리포트를 `PsychHID`로 전달합니다. 따라서 리포트는 사용자가 `ReceiveReports`나 `GetReport`를 호출하는 동안에만 운영체제로부터 수신됩니다(`GetReport`는 내부적으로 `ReceiveReports` 자동 호출을 포함합니다). 리포트 손실을 피하려면 `ReceiveReports`를 자주 호출해야 합니다. `ReceiveReports`를 한 번 호출하는 동안 여러 장치의 리포트를 동시에 수신할 수 있습니다.

`ReceiveReports`를 호출하면 해당 장치에서 들어오는 리포트에 대한 콜백이 (영구적으로) 활성화됩니다. 장치의 추가 리포트 수집을 멈추려면 `ReceiveReportsStop`을 호출하고, 수집을 재개하려면 `ReceiveReports`를 다시 호출하십시오. 수신된 모든 리포트를 가져오고 해당 장치의 `PsychHID` 내부 저장소를 비우려면 `GiveMeReports`를 호출하십시오. `PsychHID`는 최대 `options.maxReports`개의 리포트를 보관할 수 있으며, 저장 공간이 부족하면 새로 들어오는 리포트를 버립니다. 장시간 데이터를 수집할 때는 `PsychHID`의 저장소가 가득 차기 전에 주기적으로 `GiveMeReports`를 호출하여 비워야 할 수 있습니다.

`PsychHID`는 PMD-1208FS를 지원하기 위해 HID 리포트를 송수신하는 HID 명령을 추가하여 확장되었습니다. `PsychHID`는 다른 HID 호환 USB 장치와도 작동할 가능성이 높습니다. PMD-1208FS에 특화된 프로그래밍은 전적으로 Daq Toolbox의 MATLAB M 파일에 들어 있으며, 운영체제별로 달라지는 부분은 (바람직하게는) 전적으로 `PsychHID` 안에 들어 있습니다. `PsychHID`는 HID 표준을 따르는 완전히 범용적인 구현으로 내부 코드 중 특정 장치에 종속된 부분은 없지만, 주로 PMD-1208FS와 키보드, 마우스, 게임패드로 테스트했기 때문에 새로운 장치를 다루는 일은 약간의 모험이 될 수 있습니다.

### 참고

`SetReport`, `ReceiveReportsStop`, `GiveMeReports`
