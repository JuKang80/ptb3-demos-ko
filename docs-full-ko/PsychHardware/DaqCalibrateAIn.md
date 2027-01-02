# DaqCalibrateAIn — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/DaqCalibrateAIn
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [DaqCalibrateAIn — USB-1608FS 아날로그 입력 채널 자체 보정](../../docs/PsychHardware/DaqCalibrateAIn.md)

---

##### > Psychtoolbox > PsychHardware > Daq

### 문법 (Syntax)

```matlab
DaqCalibrateAIn(DeviceID, [AnalogChannel])
```

### 목적 (Purpose)

장치 `DeviceID`의 입력 `AnalogChannel`을 보정하기 위해 보정(calibration) 핀의 출력을 측정합니다.

### 변경 이력 (History)

- 1/10/08 mpr: 최초 작성.
- 3/5/08 mpr: 환경설정 파일이 없을 때 드러나던 버그 수정.

이 함수는 USB-1608FS용으로 작성되었습니다. 1208FS용으로 쉽게 수정할 수도 있지만, 1208FS에서는 보정 출력 레벨이 두 가지뿐이어서 유용성이 다소 떨어져 보입니다. 해당 장치용으로 수정하고 싶다면 자유롭게 수정하셔도 됩니다(작성자는 1208FS를 보유하고 있지 않아 직접 수정하지 않았습니다).

USB-1608FS를 사용 중이라면, 이 함수가 보정 단자의 출력들과 아날로그 채널의 이득 설정들을 차례로 훑으며 측정하고, 다른 함수(예: `DaqAIn`, `DaqAInScan`)에서 산출되는 수치의 해석에 적용될 보정 값을 생성합니다. 한 번에 여러 채널을 보정하고 싶다면 `AnalogChannel`에 벡터(범위 `0:7`)를 전달할 수 있습니다. 기본 채널은 `0`이며, `DeviceID` 인자를 전달하지 않으면 `DaqFind`가 실행되어 연결된 장치가 하나뿐인지 확인합니다. — mpr

채널을 보정하려면 해당하는 핀(들)을 17번 핀에 연결하십시오. 채널 0은 1번 핀을 17번 핀에, 채널 1은 3번 핀을 17번 핀에, 채널 2는 5번 핀을 17번 핀에 연결하는 패턴입니다.

---

- 원문 파일 경로: `Psychtoolbox/PsychHardware/Daq/DaqCalibrateAIn.m`
