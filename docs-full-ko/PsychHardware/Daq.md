# Daq — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Daq
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Daq — USB-1208FS 등 Measurement Computing DAQ 툴박스 개요](../../docs/PsychHardware/Daq.md)

---

##### > Psychtoolbox > PsychHardware > Daq

`Psychtoolbox/PsychHardware/Daq/`

### Daq Toolbox

USB-1024LS, USB-1208FS, USB-1408FS 또는 USB-1608FS 데이터 수집(data acquisition) 장치를 제어합니다.

Daq Toolbox는 특정 USB 데이터 수집 장치(daq)인 Measurement Computing사의 USB-1208FS(아래 URL 참고)와 통신할 수 있게 해 주는 함수 모음입니다. 이 daq 장치는 가격이 150달러이며, 나사 단자(screw terminals)로 신호가 연결된 "50 kHz" 12비트 아날로그 전압 입출력(입력 8개, 출력 2개)과 16개의 디지털 I/O 라인을 제공합니다. ("50 kHz"는 이론적 상한이며, 2005년 4월 18일 기준으로 실제 달성 속도는 2 kHz입니다. `DaqTest` 참고.) USB-1208FS는 지갑 크기이며 USB 케이블을 통해 전원을 공급받습니다. `PsychHID` 확장을 통해 MATLAB 또는 Octave 안에서 이 장치를 완벽하게 제어할 수 있습니다.

USB-1208FS 펌웨어의 각 명령에 대응하는 Daq M 파일(`DaqFunctions` 참고)이 하나씩 있으며, 장치 사용을 돕는 몇 가지 추가 함수도 함께 제공됩니다.

Daq Toolbox의 두 코드 계층에서는 플랫폼 의존성과 장치 의존성이 거의 완벽하게 분리되어 있습니다. C로 작성된 `PsychHID` MEX 파일은 플랫폼에 강하게 의존하지만, 특정 HID 호환 장치에는 독립적이며 범용 HID 명령을 제공합니다(HID, 즉 Human Interface Device는 장치와 호스트 간의 통신 프로토콜을 규정하는 USB 클래스입니다). 반면 Daq M 파일들은 HID 호환 장치인 USB-1208FS에 특화되어 있지만 플랫폼에는 독립적이므로, `PsychHID` 확장이 제공되는 어떤 컴퓨터의 MATLAB이나 Octave에서도 수정 없이 그대로 실행됩니다. Psychtoolbox 사용자들이 Daq Toolbox를 본보기로 삼아 `PsychHID`를 이용한 새 MATLAB M 파일을 쉽게 작성하고 다른 HID 호환 장치도 지원할 수 있기를 바랍니다.

응답이 없나요(NOT RESPONDING)? 예를 들어 장치의 USB 케이블을 뽑았다가 다시 꽂은 뒤 `PsychHID`가 응답하지 않으면 MATLAB이나 Octave를 종료했다가 다시 시작해 보십시오. 이렇게 하면 정상적인 통신이 확실하게 복구됩니다.

**LINUX**: MATLAB이나 Octave를 root 사용자로 실행할 필요 없이(즉 root 로그인이나 `sudo` 명령 없이) 이 함수들을 사용하려면 `PsychLinuxConfiguration` 스크립트를 한 번 실행해야 합니다. `DownloadPsychtoolbox`, `UpdatePsychtoolbox` 또는 `SetupPsychtoolbox`로 Psychtoolbox를 설치한 경우에는 자동으로 실행되지만, 그 외의 방법으로 설치했다면 수동으로 실행해야 합니다. 그다음 장치를 뽑았다가 다시 꽂으면 일반 사용자(non-root) 권한으로 접근할 수 있습니다.

— Denis Pelli, 2005년 4월 30일.

2007년 11월부터 2008년 1월까지 이 툴박스의 함수들을 USB-1608FS로 테스트했습니다. 두 장치 사이에는 눈에 띄는 하드웨어 차이가 있습니다. 특히 1608에서는 디지털 I/O 포트가 2개가 아니라 1개이고, 아날로그 출력 포트가 없습니다. 그럼에도 대부분의 명령 코드가 동일하므로 두 장치가 상당 부분의 공통 소프트웨어를 공유할 수 있습니다. 대부분의 테스트는 Leopard가 설치된 Mac Pro에 USB-1608FS를 연결해 진행했습니다(일부 테스트는 Tiger에서도 수행했으며, 이 경우 유의미한 성능 차이는 발견되지 않았습니다). 1608 장치를 사용하면서 여기 코드를 실행하는 데 문제가 있다면 `MickeyPRowe@gmail.com`으로 이메일을 보내 보시기 바랍니다.

— Mickey P. Rowe, 2008년 1월 10일.

2011년 8월부터는 MS-Windows와 GNU/Linux용 `PsychHID`가 제공됨에 따라 이 함수들이 해당 플랫폼에서도 동작합니다.

— Mario Kleiner, 2011년 8월 15일.

```matlab
web https://www.measurementcomputing.com/cbicatalog/directory.asp?dept_id=403 -browser;
web https://psychtoolbox.org/daq.html -browser;
```

관련 항목: `DaqFunctions`, `DaqTest`, `PsychHIDTest`, `PsychHID`, `PsychHardware`, `DaqPins`, `DaqCalls`, `DaqCodes`, `DaqDeviceIndex`, `DaqFind`, `DaqDIn`, `DaqDOut`, `DaqAIn`, `DaqAOut`, `DaqAInScan`, `DaqAOutScan`

---

- 원문 파일 경로: `Psychtoolbox/PsychHardware/Daq/Contents.m`
