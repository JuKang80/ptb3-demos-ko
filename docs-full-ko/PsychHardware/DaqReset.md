# DaqReset — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/DaqReset
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [DaqReset — DAQ 장치 소프트웨어 리셋 및 재열거](../../docs/PsychHardware/DaqReset.md)

---

##### > Psychtoolbox > PsychHardware > Daq

```matlab
err = DaqReset(DeviceIndex)
```

USB-1208FS 자체나 통신에 문제가 생겼다고 가정하고, 통신을 다시 수립하기 위해 장치를 재열거(re-enumerate)합니다. 그런 다음 USB-1208FS가 스스로를 리셋하도록 리셋 명령을 보내고, 통신을 다시 한번 수립하기 위해 장치를 다시 재열거합니다.

`clear PsychHID`로 인한 문제를 피하려면 (1208FS를 사용하는 경우) `DaqReset`을 호출하는 대신 USB-1208FS의 USB 케이블을 뽑았다가 다시 꽂고 MATLAB을 종료했다가 재시작하는 것을 권장합니다. Denis의 경험상 그 조합이 항상 정상 통신을 복구했습니다. 1608FS를 사용 중이라면 아래 내용을 계속 읽으십시오.

이 함수는 `"clear PsychHID"`를 두 번 호출하지만, 통신을 제대로 다시 수립하려면 그 명령을 한 번 더 실행해야 하는 경우가 여전히 잦았습니다. USB-1608FS, MATLAB 2007b, Leopard 환경에서는 Denis가 겪은 문제는 나타나지 않았으나, 장치를 열거할 때 `PsychHID`가 모든 인터페이스를 찾지 못하는 문제가 있었습니다. 이 함수를 실행한 뒤 추가로 `"clear PsychHID"` 명령을 실행하면 문제가 해결되었으므로, 이 경우에 대한 권장 사항은 Denis와 정반대입니다. 문제를 해결하기 위해 MATLAB을 재시작하거나 장치를 뽑았다가 다시 꽂을 필요가 전혀 없었습니다. 따라서 이 명령을 실행한 뒤 `"clear PsychHID"`를 실행하고, 이어서 `"daq=DaqFind"` 또는 (Measurement Computing사의 A/D 변환기가 두 대 이상 연결되어 있다면) `"daqs=DaqDeviceIndex"`를 시도해 보기를 권장합니다. — mpr

Snow Leopard 및 MATLAB R2010a 환경에서는 위의 호출(즉 `DaqReset` 호출 후 `"clear PsychHID"` 실행)로 응답하지 않는 1208FS와의 통신을 다시 수립할 수 있었습니다. — sdv

관련 항목: `Daq`, `DaqFunctions`, `DaqPins`, `DaqTest`, `PsychHIDTest`, `DaqFind`, `DaqDeviceIndex`

---

- 원문 파일 경로: `Psychtoolbox/PsychHardware/Daq/DaqReset.m`
