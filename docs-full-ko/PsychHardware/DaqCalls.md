# DaqCalls — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/DaqCalls
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [DaqCalls — Daq Toolbox 함수별 호출 예시 모음](../../docs/PsychHardware/DaqCalls.md)

---

##### > Psychtoolbox > PsychHardware > Daq

Daq Toolbox의 각 함수에 대한 호출 예시입니다.

### 아날로그 입출력 명령 (Analog input/output commands)

```matlab
[data,params]=DaqAIn(DeviceIndex,options);                   % Read analog in (works)
[data,params]=DaqAInScan(DeviceIndex,options);               % Scan analog channels (works)
          err=DaqAInStop(DeviceIndex);                       % Stop input scan (works)
       params=DaqAInScanBegin(DeviceIndex,options);          % Begin sampling. (works)
       params=DaqAInScanContinue(DeviceIndex,options);       % Continue sampling: transfer data from Mac OS to PsychHID. (works)
[data,params]=DaqAInScanEnd(DeviceIndex,options);            % End sampling: data are returned. (works)
          err=DaqALoadQueue(DeviceIndex,channel,gain);       % Set channel gains (works)
          err=DaqAOut(DeviceIndex,channel,v);                % Write analog out (does not work with 1608FS – no analog output)
       params=DaqAOutScan(DeviceIndex,v,options);            % Clocked analog out (does not work with 1608FS – no analog output)
          err=DaqAOutStop(DeviceIndex);                      % Stop output scan (does not work with 1608FS – no analog output)
```

- `DaqAIn`: 아날로그 입력 읽기 (동작함)
- `DaqAInScan`: 아날로그 채널 스캔 (동작함)
- `DaqAInStop`: 입력 스캔 중지 (동작함)
- `DaqAInScanBegin`: 샘플링 시작 (동작함)
- `DaqAInScanContinue`: 샘플링 계속 — macOS에서 `PsychHID`로 데이터 전송 (동작함)
- `DaqAInScanEnd`: 샘플링 종료 — 데이터 반환 (동작함)
- `DaqALoadQueue`: 채널 이득 설정 (동작함)
- `DaqAOut`: 아날로그 출력 쓰기 (1608FS에서는 동작하지 않음 — 아날로그 출력 없음)
- `DaqAOutScan`: 클록 동기화 아날로그 출력 (1608FS에서는 동작하지 않음 — 아날로그 출력 없음)
- `DaqAOutStop`: 출력 스캔 중지 (1608FS에서는 동작하지 않음 — 아날로그 출력 없음)

### 디지털 입출력 명령 (Digital input/output commands)

```matlab
          err=DaqDConfigPort(DeviceIndex,port,direction);    % Configure digital port (works)
         data=DaqDIn(DeviceIndex);                           % Read digital ports (works)
          err=DaqDOut(DeviceIndex,port,data);                % Write digital port (works)
          err=DaqDConfigPortBit(DeviceIndex,BitNo,direction);% Configure individual port bits (works on 1608FS only; also beware: physical input overrides config)
     BitValue=DaqDReadBit(DeviceIndex,BitNo);                % Read single bit from digital port (works on 1608FS only)
          err=DaqDWriteBit(DeviceIndex,BitNo);               % Write single bit to digital port (works on 1608FS only)
```

- `DaqDConfigPort`: 디지털 포트 구성 (동작함)
- `DaqDIn`: 디지털 포트 읽기 (동작함)
- `DaqDOut`: 디지털 포트 쓰기 (동작함)
- `DaqDConfigPortBit`: 개별 포트 비트 구성 (1608FS 전용; 물리적 입력이 설정을 덮어쓸 수 있음에 주의)
- `DaqDReadBit`: 디지털 포트에서 단일 비트 읽기 (1608FS 전용)
- `DaqDWriteBit`: 디지털 포트에 단일 비트 쓰기 (1608FS 전용)

### 기타 명령 (Miscellaneous commands)

```matlab
          daq=DaqDeviceIndex;                                % Get reference(s) to our device(s); (works)
          daq=DaqFind;                                       % Return DeviceIndex iff one device is connected (works)
          err=DaqBlinkLED(DeviceIndex);                      % Cause LED to blink (works)
          err=DaqCInit(DeviceIndex);                         % Initialize counter (works)
        count=DaqCIn(DeviceIndex);                           % Read counter (works)
         data=DaqGetAll(DeviceIndex);                        % Retrieve all analog and digital input values (does not work on 1608FS)
       status=DaqGetStatus(DeviceIndex);                     % Retrieve device status (works)
          err=DaqReset(DeviceIndex);                         % Reset the device (sort of works)
          err=DaqSetCal(DeviceIndex,on);                     % Set CAL output (works)
              DaqCalibrateAIn(DeviceIndex,channel);          % Compare input/output and write calibration data to file (1608FS only)
          err=DaqSetSync(DeviceIndex,type);                  % Configure sync (works)
          err=DaqSetTrigger(DeviceIndex,rising);             % Configure ext. trigger (works)
```

- `DaqDeviceIndex`: 장치 참조(들) 조회 (동작함)
- `DaqFind`: 장치가 정확히 하나 연결된 경우에만 `DeviceIndex` 반환 (동작함)
- `DaqBlinkLED`: LED 점멸 (동작함)
- `DaqCInit`: 카운터 초기화 (동작함)
- `DaqCIn`: 카운터 읽기 (동작함)
- `DaqGetAll`: 모든 아날로그·디지털 입력 값 조회 (1608FS에서는 동작하지 않음)
- `DaqGetStatus`: 장치 상태 조회 (동작함)
- `DaqReset`: 장치 리셋 (어느 정도 동작함)
- `DaqSetCal`: CAL 출력 설정 (동작함)
- `DaqCalibrateAIn`: 입출력 비교 및 보정 데이터를 파일에 기록 (1608FS 전용)
- `DaqSetSync`: 동기화(sync) 구성 (동작함)
- `DaqSetTrigger`: 외부 트리거 구성 (동작함)

### 메모리 명령 (Memory commands)

```matlab
         data=DaqMemRead(DeviceIndex,address,bytes);         % Read memory (works)
          err=DaqMemWrite(DeviceIndex,address,data);         % Write memory (works)
         data=DaqReadCode(DeviceIndex,address,bytes);        % Read program memory (works)
          err=DaqPrepareDownload(DeviceIndex);               % Prepare for program memory download (works)
          err=DaqWriteCode(DeviceIndex,address,data);        % Write program memory (not adequately tested)
% For 1608 DaqWriteCode probably cannot work except in conjunction with a DaqUpdateCode function no one has written
          err=DaqWriteSerialNumber(DeviceIndex,serialstring);% Write a new serial number to device (not adequately tested)
```

- `DaqMemRead`: 메모리 읽기 (동작함)
- `DaqMemWrite`: 메모리 쓰기 (동작함)
- `DaqReadCode`: 프로그램 메모리 읽기 (동작함)
- `DaqPrepareDownload`: 프로그램 메모리 다운로드 준비 (동작함)
- `DaqWriteCode`: 프로그램 메모리 쓰기 (충분히 테스트되지 않음; 1608에서는 아무도 작성하지 않은 `DaqUpdateCode` 함수와 함께 쓰지 않으면 동작하지 않을 가능성이 높음)
- `DaqWriteSerialNumber`: 장치에 새 일련번호 쓰기 (충분히 테스트되지 않음)

관련 항목: `Daq`, `DaqFunctions`, `DaqCodes`, `DaqPins`, `DaqHelp`

---

- 원문 파일 경로: `Psychtoolbox/PsychHardware/Daq/DaqCalls.m`
