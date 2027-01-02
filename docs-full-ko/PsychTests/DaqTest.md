# DaqTest — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/DaqTest
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [DaqTest — USB-1208FS Daq Toolbox 종합 평가 테스트](../../docs/PsychTests/DaqTest.md)

---

##### > Psychtoolbox > PsychTests

```matlab
DaqTest
```

`DaqTest`는 특정 USB 데이터 수집 장치(daq)인 Measurement Computing사의 USB-1208FS(아래 URL 참고)와의 통신을 제공하는 Daq Toolbox를 평가합니다. 이 daq 장치는 가격이 150달러이며, 나사 단자(screw terminals)로 신호가 연결된 12비트 아날로그 전압 "50 kHz" 입출력(입력 8개, 출력 2개)과 16개의 디지털 I/O 라인을 제공합니다. ("50 kHz"는 이론적 상한이며, 2005년 4월 18일 기준으로 실제 달성 속도는 2 kHz입니다.) USB-1208FS는 지갑 크기이며 USB 케이블을 통해 전원을 공급받습니다. Daq Toolbox는 `PsychHID` 확장을 통해 MATLAB 안에서 이 장치를 완벽하게 제어할 수 있게 해 줍니다.

`DaqTest`는 USB-1208FS 펌웨어가 제공하는 모든 함수를 평가합니다. (아래의 일부 위험한 테스트들은 꺼져 있지만, 모험적인 사용자는 다시 활성화할 수 있습니다.) `DaqFunctions`에서 각 함수의 간략한 설명을 볼 수 있습니다.

응답이 없나요(NOT RESPONDING)? 예를 들어 장치의 USB 커넥터를 뽑았다가 다시 꽂은 뒤 `PsychHID`가 응답하지 않으면, MATLAB을 종료했다가 다시 시작해 보십시오. 이렇게 하면 정상적인 통신이 확실하게 복구됩니다.

```matlab
web https://www.measurementcomputing.com/cbicatalog/directory.asp?dept_id=403 -browser;
web https://psychtoolbox.org/daq.html -browser;
```

관련 항목: `Daq`, `DaqFunctions`, `DaqPins`, `PsychHIDTest`, `PsychHID`, `PsychHardware`, `DaqDeviceIndex`, `DaqDIn`, `DaqDOut`, `DaqAIn`, `DaqAOut`, `DaqAInScan`, `DaqAOutScan`

---

- 원문 파일 경로: `Psychtoolbox/PsychTests/DaqTest.m`
