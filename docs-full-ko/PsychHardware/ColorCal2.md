# ColorCal2 — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/ColorCal2
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [ColorCal2 — CRS ColorCal-II USB 색 측정기 제어 인터페이스](../../docs/PsychHardware/ColorCal2.md)

---

##### > Psychtoolbox > PsychHardware > ColorCal2

```matlab
varargout = ColorCal2(command, [varargin])
```

### 설명 (Description)

`ColorCal2` USB 장치와 통신하기 위한 인터페이스 함수입니다.

- **WINDOWS**: MS-Windows에서는 Linux나 OSX의 기능이 더 풍부한 USB 방식 대신 가상 COM 포트(virtual COM port) 방식을 사용해 통신해야 합니다. 그 결과 아래 목록 중 일부 명령만 지원되며, 다른 시리얼 포트 장치나 가상 COM 포트 장치가 함께 연결되어 있는 경우 드라이버에 올바른 COM 포트를 알려 주지 않으면 장치 감지가 불안정할 수 있습니다. 장치는 시스템에 추가 시리얼 포트로 나타납니다. 이 드라이버는 해당 시리얼 포트로 시리얼 연결을 열어 장치와 통신합니다.
  드라이버는 `[PsychtoolboxConfigDir 'ColorCal2Config.txt']`라는 이름의 설정 파일이 있는지 확인합니다. 해당 파일이 존재하고 읽을 수 있으며 그 텍스트 설정 파일의 첫 줄에 시리얼 포트 이름이 적혀 있으면 그 이름의 시리얼 포트를 통신에 사용하고, 그렇지 않으면 통신에 적합한 시리얼 포트를 자동 감지하려 시도합니다. 예를 들어 파일에 `COM3`이라는 텍스트 한 줄이 들어 있으면 가상 COM 포트 3을 시리얼 통신에 사용합니다.
- **macOS**: 이 함수가 동작하려면 macOS 10.12 이상이 필요합니다. 이전 macOS 버전의 경우 CRS Ltd. 웹사이트의 안내를 참고하십시오.
  `ColorCal2`의 모든 기능에 접근하려면 서드파티 `libusb-1.0.dylib`이 설치되어 있어야 합니다(`help PsychHID` 참고). 이것이 없으면 MS-Windows와 동일한 시리얼 포트 방식이 사용되며 기능이 다소 제한됩니다.
- **LINUX**: MATLAB이나 Octave를 root 사용자로 실행할 필요 없이(즉 root 로그인이나 `sudo` 명령 없이) 이 함수를 사용하려면 `PsychLinuxConfiguration`을 한 번 실행하십시오(`DownloadPsychtoolbox`, `UpdatePsychtoolbox` 또는 `SetupPsychtoolbox`로 Psychtoolbox를 설치·업데이트·설정하면 자동으로 실행됩니다). 또는 대안으로 `Psychtoolbox/PsychHardware/ColorCal2/60-cambridgeresearch-permissions.rules` 파일을 시스템의 `/etc/udev/rules.d/` 폴더로 복사하십시오. 이 일회성 복사 작업에는 관리자 권한이 필요하지만, 그 이후에는 모든 사용자가 별도 권한 없이 `ColorCal` 장치나 기타 CRS Ltd. 장치를 사용할 수 있습니다.

### 필수 입력 (Required Input)

- `command` (문자열): `ColorCal2` 장치에 보낼 명령입니다. 명령은 대소문자를 구분하지 않습니다.

### 선택적 입력 (Optional Input)

- `varargin`: 일부 `ColorCal2` 명령에 필요한 인자(들)입니다. 명령에 따라 다릅니다.

### 선택적 출력 (Optional Output)

- `varargout`: 일부 `ColorCal2` 명령이 반환하는 값(들)입니다.

### 모든 운영체제에서 지원하는 명령 목록

- `'DeviceInfo'`: 펌웨어 버전 번호, 8자리 일련번호, 펌웨어 빌드 번호 등의 장치 정보를 구조체로 조회합니다. 구조체의 필드는 `romVersion`, `serialNumber`, `buildNumber`입니다.

```matlab
% Example:
devInfo = ColorCal2('DeviceInfo');
```

- `'MeasureXYZ'`: 현재 빛의 삼자극치(tri-stimulus value)를 측정합니다. 부동소수점 형식의 `x`, `y`, `z` 필드를 가진 구조체를 반환합니다. 이 값들은 일반적으로 장치의 첫 번째 보정 행렬에 저장된 보정 행렬(calibration matrix)을 곱해 보정해야 합니다.

```matlab
% Example: Retrieve the xyz values and correct them with the 1st
%          calibration matrix.
cMatrix = ColorCal2('ReadColorMatrix');
s = ColorCal2('MeasureXYZ');
correctedValues = cMatrix(1:3,:) * [s.x s.y s.z]';
```

- `'ReadColorMatrix'` 또는 `'ReadColourMatrix'`: 장치에서 3개의 색상 보정 행렬을 모두 조회해 `9x3` 행렬로 반환합니다. 3행씩 묶어 하나의 보정 행렬을 나타냅니다. 모든 값은 부동소수점 형식입니다.
- `'ZeroCalibration'`: `ColorCal2` 장치 전자 회로의 미세한 영점 오차(zero error)를 제거합니다. 현재 광량을 읽어 영점 보정 배열(zero correction array)에 저장하며, 이후의 모든 광량 측정값에서 이 값을 뺀 뒤 반환합니다. 이 명령은 `ColorCal2`가 어두운 상태에 있을 때 실행하도록 설계되었습니다. 성공하면 `1`, 실패하면 `0`을 반환합니다. 장치 전원을 껐다 켤 때마다 이 명령을 실행해야 합니다.
- `'NeedZeroCalibration'`: 영점 보정이 필요하면 `true`, 그렇지 않으면 `false`를 반환합니다. 펌웨어 빌드 877 이상인 장치는 공장에서 보정되어 출고되므로 영점 보정이 필요하지 않습니다.
- `'Close'`: 장치와의 연결을 닫습니다. `clear all`, `clear ColorCal2`, 또는 Octave/MATLAB 종료 시에도 연결이 닫히므로 반드시 호출할 필요는 없습니다.

### Linux 및 macOS 전용 명령 (MS-Windows 미지원; macOS에서는 서드파티 `libusb-1.0.dylib` 설치 필요 — `help PsychHID` 참고)

- `'GetRawData'`: 세 광 채널 모두의 원시 데이터(raw data), 세 채널의 영점 보정 배열 내용, 그리고 트리거 ADC의 현재 측정값을 반환합니다. `Xdata`, `Xzero`, `Ydata`, `Yzero`, `Zdata`, `Zzero`, `Trigger` 필드를 담은 단일 구조체를 반환합니다. 모든 값은 가공되지 않은 원시 값입니다.
- `'LEDOn'`: LED를 켭니다.
- `'LEDOff'`: LED를 끕니다.
- `'SetLEDFunction'`: 트리거 신호가 생성될 때 LED를 점등할지 여부를 제어합니다. 이 상태는 비휘발성 메모리에 저장되어 전원을 껐다 켜도 유지됩니다. 추가 인자 1개(`0` 또는 `1`)를 받습니다. `0` = 트리거 시 LED 비활성, `1` = 트리거 시 LED 활성.
- `'SetTriggerThreshold'`: 트리거 펄스가 생성되기 전에 트리거 ADC의 1차 도함수(first derivative)가 초과해야 하는 임계값을 설정합니다. 비휘발성 메모리에 저장되어 전원을 껐다 켜도 유지됩니다. 트리거 임계값인 추가 인자 1개를 받습니다.
- `'StartBootloader'`: 펌웨어 업그레이드를 준비하기 위해 `ColorCal2`가 내부 부트로더(bootloader)를 시작하도록 합니다.

---

- 원문 파일 경로: `Psychtoolbox/PsychHardware/ColorCal2/ColorCal2.m`
