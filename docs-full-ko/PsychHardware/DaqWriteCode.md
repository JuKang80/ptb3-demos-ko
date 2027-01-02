# DaqWriteCode — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/DaqWriteCode
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [DaqWriteCode — DAQ 프로그램 메모리 및 설정 영역 쓰기](../../docs/PsychHardware/DaqWriteCode.md)

---

##### > Psychtoolbox > PsychHardware > Daq

```matlab
err = DaqWriteCode(DeviceIndex, address, data)
```

USB-1208FS: 프로그램 메모리에 씁니다. 이 명령은 장치의 프로그램 메모리에 데이터를 기록합니다. 장치가 업데이트 모드(`PrepareDownload` 참고)에 있지 않으면 이 명령은 수락되지 않습니다. `WriteCode` 명령은 보통 새 hex 파일을 다운로드할 때 사용되므로 hex 파일에 나타날 수 있는 메모리 주소 범위를 지원합니다.

주소 범위는 다음과 같습니다:

- `0x000000 - 0x007AFF`: FLASH 프로그램 메모리
- `0x200000 - 0x200007`: ID 메모리 (일련번호가 여기에 저장됨)
- `0x300000 - 0x30000F`: CONFIG 메모리 (프로세서 구성 데이터)
- `0xF00000 - 0xF03FFF`: EEPROM 메모리

FLASH 프로그램 메모리에 쓸 때는 `length(data)`가 반드시 `32`여야 하며, 장치는 64바이트 경계에서 시작하는 연속된 32바이트 청크(chunk) 단위로 데이터를 수신해야 합니다. 다른 종류의 메모리에 쓸 때는 `length(data)`가 최대 `32`바이트 이하의 임의 바이트 수일 수 있습니다.

- `DeviceIndex`: 작은 정수로, `PsychHID('Devices')`가 반환한 배열에서 원하는 USB-1208FS 장치의 인터페이스 0에 해당하는 HID 장치를 지정하는 배열 인덱스입니다.
- `address`: 쓰기를 시작할 24비트 시작 주소입니다.
- `data`: 최대 길이가 `32`인 벡터로, 원소 하나가 1바이트에 해당합니다.

관련 항목: `Daq`, `DaqFunctions`, `DaqPins`, `DaqTest`, `PsychHIDTest`

### 변경 이력

- 4/15/05 dgp: 최초 작성.
- 12/2x/07 mpr: 테스트해 본 결과 부족한 점이 있음을 확인.
- 1/11/08 mpr: Daq 함수 전반의 일관성 개선 작업.

현재 이 코드가 동작하도록 수정할 계획은 없지만, 2008년 1월 8일에 이 코드가 현 상태 그대로 동작할 수도 있다는 사실을 알게 되었습니다. Linux 커뮤니티가 작성한 소스 파일의 주석에 따르면, 이 함수는 실제로 프로그램 메모리에 바로 쓰기를 수행하지 않고 코드 이미지를 외부 SRAM에 올려 두기만 하며, 프로그램을 장치의 플래시 메모리에 기록하려면 이어서 `UpdateCode`를 호출해야 합니다. `UpdateCode` 명령의 명령 코드는 `84`인데, Denis는 1208FS 목록에 이를 기재하지 않았습니다. 이것이 1208과 1608의 차이인지, 아니면 Denis가 찾지 않아 발견하지 못한 것인지는 확인하지 않았습니다. 어쨌든 `UpdateCode` 명령에 대한 `PsychHID` 래퍼를 작성할 계획은 현재 없으므로, 이 기능이 필요하다면 직접 작성해야 할 것입니다. 그리고 그렇게 한다면 프로그램 메모리가 올바르게 기록되었는지 검증하기 위해 `ReadChecksum`(명령 코드 `82`)도 함께 살펴보는 것이 좋습니다. — mpr

---

- 원문 파일 경로: `Psychtoolbox/PsychHardware/Daq/DaqWriteCode.m`
