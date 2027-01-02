# CMCheckInit — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/CMCheckInit
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [CMCheckInit — 색 측정기(광도계·분광복사계) 초기화](../../docs/PsychHardware/CMCheckInit.md)

---

##### > Psychtoolbox > PsychHardware

```matlab
CMCheckInit([meterType], [PortString])
```

색 측정기(color meter)를 초기화합니다. 이 루틴은 지정된 `'meterType'`에 해당하는 저수준 루틴을 호출합니다. 저수준 루틴이 실패하면 재시도한 뒤 사용자에게 적절한 조치를 취하도록 안내합니다. 저수준 루틴이 성공하면 아무 메시지도 출력하지 않습니다.

### 지원되는 색 측정기 목록

- `meterType 1`: PR650 (기본값)
- `meterType 2`: CVI (`CVIToolbox` 필요) — 아직 구현되지 않음!
- `meterType 3`: CRS Colorimeter
- `meterType 4`: PR655
- `meterType 5`: PR670
- `meterType 6`: PR705
- `meterType 7`: CRS `ColorCal2`

PR 시리즈 색도계/분광복사계에서 `'PortString'`은 장치가 연결된 시리얼 포트 또는 Serial-over-USB 포트의 장치 문자열 이름(선택 사항)입니다. 지정하지 않으면 이 루틴은 여러 파일과 내장 기본값을 사용해 적절한 포트를 찾으려 시도합니다. MATLAB/Octave 검색 경로에 `'CMPreferredPort.txt'` 파일이 있으면 해당 파일을 파싱해 사용할 `PortString`을 읽고, 없으면 이 루틴 내부에 하드코딩된 기본값을 사용합니다.

PR-XXX용 `'PRXXXPorts'`라는 이름의 보정 파일(calibration file)이 존재하면 `CMPrefferedPort.txt`의 설정을 덮어씁니다. 이 파일에 들어 있는 구조체에는 두 가지 형식이 가능합니다. 구조체에 `PortString` 필드가 있으면 이 값을 `FindSerialPort` 루틴에 전달해 실제 포트를 얻습니다. 그렇지 않고 구조체에 `.in` 필드가 있으면 해당 문자열을 직접 사용합니다.

CRS `ColorCal` 같은 다른 색도계는 각자 고유한 설정 메서드를 가지며, 이 루틴은 기본 설정으로 해당 설정 코드를 호출하기만 합니다.

### 변경 이력

- 9/15/93 dhb: 새 `CMInit`을 올바르게 사용하도록 수정.
- 1/18/94 jms: `gHardware` 스위치 추가.
- 1/24/94 dhb: `gHardware` 스위치의 부호 변경.
- 2/20/94 dhb: `CM...` 루틴 대신 `CMETER`를 통해 호출하도록 변경.
- 4/4/00 dhb: 선택적 포트 이름 추가(SERIAL 버전에서만 사용).
- 9/11/00 dhb: `meterType` 추가.
- 1/4/02 dhb, ly: OS9 버전이 Megawolf 보드 및 SERIAL과 함께 동작하도록 수정 시도.
- 1/10/02 dhb, ly: 호출 규약 변경. 포트 전달을 제거하고, `PsychCalLocalData`에 "calibration" 파일이 있으면 거기서 포트를 읽도록 변경.
- 4/13/02 dgp: 코드 정리.
- 2/26/03 dhb: CRS Colorimeter 추가, PR-650의 `meterType`을 1로 변경.
- 10/05/06 dhb, cgb: OSX 버전 작성.
- 11/27/07 mpr: OS X에서 하드코딩된 `portNameIn`을 `FindSerialPort`로 교체하고, 더 견고하고 사용자 친화적으로 개선 시도. Mac Pro, Mac OS 10.5.1, MATLAB 2007b 환경에서만 테스트됨. 다른 시스템에서는 추가 조정이 필요할 수 있음.
- 2/07/09 mk, tbc: PR-655 지원 추가.
- 2/07/09 mk: `SerialComm` 대신 `IOPort`를 사용하는 실험적 설정 코드 추가.
- 2/11/09 cgb, mk: 소소한 수정 — 이제 기본값으로 `SerialComm` 대신 `IOPort`를 사용함. PR650과 PR655 툴박스 모두에서 동작 확인.
- 7/16/12 dhb: 64비트 MATLAB에 맞는 전역 기본값 선택. 다른 기능을 깨뜨리지 않는 방식이길 바람.
- 7/20/12 dhb: 7/16/12 변경 취소. 오류 원인은 경로에 남아 있던 구버전 `IOPort` 때문이었음.
- 12/04/12 zlb: PR-705 지원 추가.
- 4/10/13 dhb: `PRXXXPorts` 보정 파일을 통해 더 유연한 동작 지원.
- 1/25/13 dhb, ms: PR-670 실패 시 더 많은 정보 출력. 긴 보정 루프에서 루틴을 여러 번 호출할 때 간헐적으로 초기화가 실패하는 문제를 추적하기 위함.
- 6/11/17 mk: 더 이상 사용하지 않는 `SerialComm()` 드라이버 경로 제거.

---

- 원문 파일 경로: `Psychtoolbox/PsychHardware/CMCheckInit.m`
