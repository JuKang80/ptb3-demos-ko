# PsychHardware — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/PsychHardware
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [PsychHardware — 외부 하드웨어 제어 폴더 개요](../../docs/PsychHardware/PsychHardware.md)

---

##### > Psychtoolbox > PsychHardware

`Psychtoolbox:PsychHardware`
컴퓨터 외부의 세계를 감지하고 제어합니다. 키보드와 마우스에 대해서는 `PsychBasic`을 참고하십시오. 기타 USB 장치에 대해서는 다음 명령으로 웹 페이지를 확인하십시오.

```matlab
web https://psychtoolbox.org/usb.html -browser;
```

- `CedrusResponseBox` — 전체 OS: Cedrus의 RB-x30 반응 상자 지원.
- `CMCheckInit` — 전체 OS: 색채계(color meter)의 전원을 켜고 연결합니다.
- `CMClose` — 전체 OS: 색채계의 전원을 끕니다.
- `CMUBox` — 전체 OS: `CMUBox` 또는 PST(E-Prime) 시리얼 포트 버튼 반응 상자와 Bitwhacker 및 fORP 시리얼 포트 반응 상자에 접근합니다.
- `ColorCal2` — 전체 OS: CRS `ColorCal`-II 장치 인터페이스입니다.
- `DatapixxToolbox` — 전체 OS: VPixx Inc.의 다양한 장치(`DataPixx`, `ViewPixx` 등)를 제어하기 위한 툴박스입니다.
- `FindSerialPort` — 전체 OS: 특정 입력 문자열과 연결된 포트 번호를 찾습니다.
- `FORP` — 전체 OS: `FiberOpticResponsePad`에 대한 구식(더 이상 사용되지 않는) 지원입니다.
- `HoritaTitler` — 전체 OS: Horita SCT-50 비디오 타이틀러(video titler) 및 호환 장치를 제어합니다.
- `MeasSpd` — 전체 OS: 색채계를 사용하여 분광 전력 분포(spectral power distribution)를 측정합니다.
- `MeasXYZ` — 전체 OS: 색채계를 사용하여 XYZ 좌표를 측정합니다.
- `nvstusb-extractfw` — Linux: NVidia NVision 키트용 펌웨어를 추출합니다. `help NVision3D`를 참고하십시오.
- `PR650Toolbox` — 전체 OS: PR650 색채계(Colorimeter)와 통신합니다.
- `PR655Toolbox` — 전체 OS: PR655 색채계와 통신합니다.
- `PR670Toolbox` — 전체 OS: PR670 색채계와 통신합니다.
- `Daq` 폴더 — 전체 OS: USB-1208FS 데이터 수집(data acquisition) 장치와 1408FS, 1608FS 및 아마도 1024LS(1024LS는 미테스트)를 제어합니다.
- `Gamepad` — 전체 OS: USB 게임 컨트롤러를 읽습니다. 이전 명칭은 "Joystick"입니다.
- `GetGamepadIndices` — 전체 OS: `PsychHID` 장치 목록에서 게임패드의 인덱스를 가져옵니다.
- `GetKeyboardIndices` — 전체 OS: `PsychHID` 장치 목록에서 키보드의 인덱스를 가져옵니다.
- `GetMouseIndices` — 전체 OS: `PsychHID` 장치 목록에서 마우스의 인덱스를 가져옵니다.
- `GetTouchDeviceIndices` — 전체 OS: `PsychHID` 장치 목록에서 터치 장치(터치스크린, 터치패드 등)의 인덱스를 가져옵니다.
- `GetTouchDeviceInfo` — 전체 OS: 지정한 터치 장치에 대한 정보를 가져옵니다.
- `GetTouchValuators` — 전체 OS: 터치 밸류에이터(touch valuator) 집합에서 의미 있는 정보를 추출합니다.
- `GetNTP` — 전체 OS: NTP 서버에서 시간을 조회합니다.
- `OptiCAL` — 전체 OS: CRS `OptiCAL` 휘도계(luminance meter) 장치 인터페이스입니다.
- `PsychGPURasterizerOffsets` — 전체 OS: GPU 드라이버에서 콘텐츠의 공간적 위치 어긋남(spatial misplacement)을 테스트합니다.
- `PsychGPUTestAndTweakGammaTables` — 전체 OS: 보조 함수입니다. `DataPixx` 등과 Bits#용 감마 테이블을 자동으로 미세 조정합니다.
- `PsychHID` — 전체 OS: 모든 HID 호환 USB 장치에서 읽기/쓰기를 수행합니다. 웹 페이지를 참고하십시오: `web https://psychtoolbox.org/usb.html`
- `PsychPhotodiode` — 전체 OS: 포토다이오드와 `PsychPortAudio`를 통해 시각 자극 제시 시점(onset)을 측정합니다.
- `PsychPowerMate` — Linux: Griffin Technologies `PowerMate` USB 노브(knob)용 드라이버입니다.
- `PsychRTBox` — 전체 OS: `RTBox` 반응 시간 버튼 상자용 드라이버입니다.
- `PsychVRToolbox` — 전체 OS: 가상 현실(Virtual Reality) 장치에 접근하고 사용하기 위한 함수 모음입니다.
- `Snd` — 전체 OS: 소리를 재생합니다. 간단한 소리 전용입니다. 본격적인 소리 재생과 녹음에는 `PsychPortAudio`를 사용하십시오.

---

- `EyelinkToolbox` — 전체 OS: SR-Research Eyelink 시선 추적기(gazetracker)를 제어하기 위한 툴박스입니다.
- `iViewXToolbox` — 전체 OS: MSI-Research iView 시선 추적기를 제어하기 위한 툴박스입니다.
- `NetStation` — 전체 OS: 네트워크를 통해 EGI Netstation EEG 기록 시스템을 제어합니다.
- `XOrgConfCreator` — Linux: X11 설정 파일을 쉽게 생성하기 위한 설정 도우미입니다.
- `XOrgConfSelector` — Linux: X11 설정 파일을 쉽게 선택하기 위한 도우미입니다.

### Minolta Toolbox

Minolta LS-110 휘도계로부터 휘도 데이터를 읽는 데 사용할 수 있는 m-파일과 예제 코드 모음입니다. LUT를 생성하기 위한 간단한 프로그램이 포함되어 있습니다.

```matlab
web https://cornelis.med.rug.nl/pub/psychtoolboxstuff/minoltatoolbox.sit -browser;
```

### TCP/UDP/IP Toolbox 2.0.5

이 툴박스는 MATLAB에서 TCP/IP 연결을 설정하거나 UDP/IP 패킷을 송수신하는 데 사용할 수 있습니다. 인트라넷/인터넷을 통해 MATLAB 프로세스 간 또는 다른 애플리케이션 간에 데이터를 전송할 수 있습니다. 서버 또는 클라이언트로 동작할 수 있으며 문자열, 모든 데이터 타입의 배열, 파일 또는 MATLAB 변수를 전송할 수 있습니다. 이 릴리스에는 `mexmac` 파일이 포함되어 있지 않지만, 이 툴박스는 Mac OS X에서도 그대로 완벽하게 동작합니다. MATLAB 7.0.1과 Mac OS X 10.3.7에서 테스트되었습니다. 메인 `pnet.c` 파일에 MEX 명령을 실행하기만 하면 `pnet.mexmac`이 생성됩니다.

```matlab
web https://www.mathworks.com/Matlabcentral/fileexchange/loadFile.do?objectId=345&objectType=file -browser;
```

### 참고

`PsychHID`, `Daq`, `Gamepad`

---

- 경로: `Psychtoolbox/PsychHardware/Contents.m`
- GitHub 원문: [GitHub에서 최신 버전 가져오기](https://raw.github.com/Psychtoolbox-3/Psychtoolbox-3/beta/Psychtoolbox/PsychHardware/Contents.m) | [변경 이력 보기](https://github.com/Psychtoolbox-3/Psychtoolbox-3/commits/beta/Psychtoolbox/PsychHardware/Contents.m)
