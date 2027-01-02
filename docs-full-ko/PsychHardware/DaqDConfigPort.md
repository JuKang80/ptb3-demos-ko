# DaqDConfigPort — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/DaqDConfigPort
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [DaqDConfigPort — 디지털 I/O 포트 입출력 방향 설정](../../docs/PsychHardware/DaqDConfigPort.md)

---

##### > Psychtoolbox > PsychHardware > Daq

```matlab
err = DaqDConfigPort(DeviceIndex, port, direction)
```

**USB-1208FS**: 디지털 포트를 구성합니다. 이 명령은 DIO 포트의 방향을 입력 또는 출력으로 설정합니다.

- `DeviceIndex`: 작은 정수로, `PsychHID('Devices')`가 반환한 배열에서 원하는 USB-1208FS 장치의 인터페이스 0에 해당하는 HID 장치를 지정하는 배열 인덱스입니다.
- `port`: `0` = 포트 A, `1` = 포트 B
- `direction`: `0` = 출력(output), `1` = 입력(input)

**USB-1608FS**: 포트가 하나뿐이므로 두 번째 인자는 의미가 없습니다. 1608FS 장치에 3개의 인자를 전달하면 두 번째 인자는 무시됩니다. 1608FS용 별도 함수를 작성하면 더 효율적일 수 있겠지만, 이 함수가 최대 속도가 최우선 요구 사항인 시점에 사용되지는 않을 것으로 보입니다.

관련 항목: `Daq`, `DaqFunctions`, `DaqPins`, `DaqTest`, `PsychHIDTest`

**USB-1024LS**: 세 개의 포트가 있습니다: `1` = 포트 A, `4` = 포트 B, `10` = 포트 C(`8` = portC low와 `2` = portC high의 합). 이 카드는 포트 A 또는 B를 출력으로, 포트 C 전체를 입력으로 사용하는 구성에서 잘 동작함이 검증되었습니다.

### 변경 이력

- 4/15/05 dgp: 최초 작성.
- 12/18/07 mpr: 1608용으로 확장.
- 1/11/08 mpr: Daq 함수 전반의 일관성 개선 작업.
- 5/22/08 mk: USB-1024LS 장치 지원 추가(미테스트!).
- 5/23/08 mk: HID 장치 목록 캐싱 추가.
- 8/12/2010 sdv: 다른 HID 장치들의 이름이 짧을 때 발생하던 오류 수정.
- 07/31/16 mk: 1024LS에 대한 실험적 기능 메모 제거(테스트 완료 및 정상 동작 확인).

---

- 원문 파일 경로: `Psychtoolbox/PsychHardware/Daq/DaqDConfigPort.m`
