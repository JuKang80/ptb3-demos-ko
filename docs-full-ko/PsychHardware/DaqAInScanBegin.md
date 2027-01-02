# DaqAInScanBegin — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/DaqAInScanBegin
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [DaqAInScanBegin — 비동기 아날로그 입력 스캔 시작](../../docs/PsychHardware/DaqAInScanBegin.md)

---

##### > Psychtoolbox > PsychHardware > Daq

```matlab
params = DaqAInScanBegin(DeviceIndex, options)
```

계속(continue)이나 종료(end) 없이 시작(begin)만 수행하도록 옵션을 설정해 `DaqAInScan`을 호출합니다. 이후 (원하는 만큼 여러 번) `DaqAInScanContinue`를 호출하고, 마지막에 `DaqAInScanEnd`를 호출해 데이터를 가져와야 합니다. 예시는 다음과 같습니다:

```matlab
options.FirstChannel = FirstChannel;
options.LastChannel = LastChannel;
options.count = count;
options.f = f;
params = DaqAInScanBegin(DeviceIndex, options);
for i = 1:frames
    % add code here doing something useful
    params = DaqAInScanContinue(DeviceIndex, options);
end
params = DaqAInScanContinue(DeviceIndex, options);
[data, params] = DaqAInScanEnd(DeviceIndex, options);
```

관련 항목: `DaqAInScan`, `DaqAInScanContinue`, `DaqAInScanEnd`, `Daq`, `DaqPins`, `DaqTest`, `PsychHIDTest`

---

- 원문 파일 경로: `Psychtoolbox/PsychHardware/Daq/DaqAInScanBegin.m`
