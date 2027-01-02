# DaqAInScanContinue — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/DaqAInScanContinue
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [DaqAInScanContinue — 진행 중인 아날로그 입력 스캔 리포트 수신 및 실시간 조회](../../docs/PsychHardware/DaqAInScanContinue.md)

---

##### > Psychtoolbox > PsychHardware > Daq

```matlab
[params, data] = DaqAInScanContinue(DeviceIndex, options [, wantLiveData=0])
```

시작(begin)이나 종료(end) 없이 계속(continue)만 수행하도록 옵션을 설정해 `DaqAInScan`을 호출합니다. 시스템에서 `PsychHID`로 리포트를 계속 전송하기 위해 `DaqAInScanContinue`를 원하는 만큼 여러 번 호출할 수 있습니다. 최종적으로는 `DaqAInScanEnd`를 호출해 데이터 수집을 종료하고 남아 있는 모든 데이터를 가져와야 합니다.

이미 수집된 데이터를 중간에 가져오고 싶다면 선택적 플래그 `'wantLiveData'`를 `1`로 설정하십시오. 그러면 이미 수신된 모든 데이터가 `DaqAInScanEnd`가 제공하는 것과 동일한 형식으로 선택적 반환 인자 `'data'`에 반환됩니다.

관련 항목: `DaqAInScan`, `DaqAInScanBegin`, `DaqAInScanEnd`, `Daq`, `DaqPins`, `DaqTest`, `PsychHIDTest`

---

- 원문 파일 경로: `Psychtoolbox/PsychHardware/Daq/DaqAInScanContinue.m`
