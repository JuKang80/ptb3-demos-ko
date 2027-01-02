# DaqPrepareDownload — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/DaqPrepareDownload
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [DaqPrepareDownload — 프로그램 메모리 업데이트 모드 진입·해제](../../docs/PsychHardware/DaqPrepareDownload.md)

---

##### > Psychtoolbox > PsychHardware > Daq

```matlab
err = DaqPrepareDownload(DeviceIndex, [ProgramModeFlag])
```

USB-1208FS: 프로그램 메모리 다운로드를 준비합니다. 이 명령은 장치를 코드 업데이트 모드(code update mode)로 전환합니다. 추가 안전장치로서 잠금 해제(unlock) 코드가 올바라야 합니다. `WriteCode`로 코드를 전송하기 전에 이 함수를 한 번 호출하십시오. 코드 업데이트 모드가 아니면 모든 `WriteCode` 명령은 무시됩니다. USB-1208FS 펌웨어 매뉴얼에는 `"code update mode"` 상태가 얼마나 오래 지속되는지, 또는 어떻게 다시 끌 수 있는지 명시되어 있지 않습니다. 다만 `DaqGetStatus` 명령은 이 상태를 보고합니다.

- `DeviceIndex`: 작은 정수로, `PsychHID('Devices')`가 반환한 배열에서 원하는 USB-1208FS 장치의 인터페이스 0에 해당하는 HID 장치를 지정하는 배열 인덱스입니다.

관련 항목: `DaqWriteCode`, `Daq`, `DaqTest`, `PsychHIDTest`

USB-1608FS로 테스트한 결과, 올바른 잠금 해제 코드가 아닌 다른 값을 담은 리포트를 보내면 장치가 프로그램 모드를 빠져나가는 것을 확인했습니다. 따라서 사용자가 두 상태 사이를 전환할 수 있도록 이 함수를 수정했습니다. 두 번째 인자를 전달하지 않으면 장치를 프로그램 모드로 진입시키려는 것으로 가정하며, 두 번째 인자가 `0`이면 장치를 프로그램 모드에서 해제(또는 해제 상태 유지)합니다.

---

- 원문 파일 경로: `Psychtoolbox/PsychHardware/Daq/DaqPrepareDownload.m`
