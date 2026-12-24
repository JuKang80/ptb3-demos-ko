# ColorCal2 — CRS ColorCal-II 색 측정기 인터페이스

- 원문: https://psychtoolbox.org/docs/ColorCal2
- 확인 날짜: 2026-12-23
- 번역 범위: 핵심 발췌·설명 재구성 (명령 목록 전체 포함, 플랫폼별 설치 절차는 요약)

```matlab
varargout = ColorCal2(command, [varargin])
```

ColorCal2 USB 장치와 통신하는 인터페이스 함수예요. 명령 문자열은 대소문자를 가리지 않아요.

## 플랫폼 주의

- Windows: 기능이 더 많은 USB 방식 대신 가상 COM 포트(시리얼) 방식으로 통신해요. 그래서 지원 명령이 아래 일부로 줄고, 다른 시리얼 장치가 있으면 자동 탐지가 덜 안정적일 수 있어요. 설정 파일 `ColorCal2Config.txt`의 첫 줄에 포트 이름(예: COM3)을 적어 두면 그 포트를 써요.
- macOS: 10.12 이상이 필요해요. 전체 기능을 쓰려면 서드파티 libusb-1.0.dylib가 있어야 하고, 없으면 Windows처럼 시리얼 방식으로 제한돼요.
- Linux: root 없이 쓰려면 PsychLinuxConfiguration을 한 번 실행하거나, 권한 규칙 파일(60-cambridgeresearch-permissions.rules)을 /etc/udev/rules.d/에 복사해요. 복사는 한 번만 관리자 권한이 필요해요.

## 모든 운영체제 공통 명령

- `DeviceInfo`: 펌웨어 버전, 8자리 시리얼 번호, 펌웨어 빌드 번호를 구조체(romVersion, serialNumber, buildNumber)로 반환해요.
- `MeasureXYZ`: 현재 빛의 삼자극값을 x, y, z 필드의 구조체로 반환해요. 값은 장치에 저장된 첫 번째 보정 행렬을 곱해 보정해야 해요.
- `ReadColorMatrix`(또는 `ReadColourMatrix`): 색 보정 행렬 3개를 모두 읽어 9x3 행렬로 반환해요. 3행씩이 행렬 하나예요.
- `ZeroCalibration`: 전자 회로의 작은 영점 오차를 없애요. 어두운 상태에서 실행하고, 이후 측정값에서 이 값을 빼요. 성공하면 1, 실패하면 0을 반환하며, 전원을 켤 때마다 다시 실행해야 해요.
- `NeedZeroCalibration`: 영점 보정이 필요하면 true를 반환해요. 펌웨어 빌드 877 이상은 공장 보정이 돼 있어 필요 없어요.
- `Close`: 장치 연결을 닫아요. `clear all`이나 MATLAB/Octave 종료로도 닫혀서 필수는 아니에요.

## Linux·macOS 전용 명령 (Windows 미지원, macOS는 libusb 필요)

- `GetRawData`: 세 빛 채널의 원시 데이터, 영점 보정 배열, 트리거 ADC 현재값을 구조체(Xdata, Xzero, Ydata, Yzero, Zdata, Zzero, Trigger)로 반환해요.
- `LEDOn` / `LEDOff`: LED를 켜고 꺼요.
- `SetLEDFunction`: 트리거 신호가 생길 때 LED를 켤지 정해요(0 또는 1). 비휘발성 메모리에 저장돼 전원을 껐다 켜도 유지돼요.
- `SetTriggerThreshold`: 트리거 펄스를 만들기 위해 트리거 ADC의 1차 미분이 넘어야 할 임계값을 정해요. 역시 비휘발성 메모리에 저장돼요.
- `StartBootloader`: 펌웨어 업그레이드를 준비하려고 내부 부트로더를 시작해요.

[역주] 원문의 "seee"는 see의 오타예요.
