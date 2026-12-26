# Datapixx — VPixx DataPixx 저수준 제어 MEX 개요

- 원문: https://psychtoolbox.org/docs/Datapixx
- 확인 날짜: 2026-12-23
- 번역 범위: 핵심 발췌·설명 재구성 (하위 명령 전체 목록은 계열별로 묶음, 개별 명령 상세는 단독 페이지 참조)

VPixx Technologies의 DataPixx 장치를 정밀 제어하는 MEX 파일이에요. 함수가 많아서 MATLAB에서 `Datapixx`를 입력하면 목록이 나오고, 특정 함수는 이름 뒤에 물음표를 붙여 확인해요(예: `Datapixx('Open?')` 또는 `Datapixx Open?`).

대부분은 이 함수를 직접 쓰지 않고 고수준 PsychDataPixx로 흔한 작업을 처리하라고 안내해요. Datapixx 비디오 연산 설정은 PsychImaging 도움말을, 데모와 도우미 함수 개요는 `help DatapixxToolbox`를 보라고 해요.

## 하위 명령 계열

- 설정: `Open`, `SelectDevice`([deviceType=-1][, deviceName]), `IsReady`, `IsDatapixx`, `IsDatapixx2`, `IsViewpixx`, `IsViewpixx3D`, `IsPropixxCtrl`, `IsPropixx`, `Close`
- 전역 시스템 정보: `GetRamSize`, `GetFirmwareRev`, `GetTime`, `SetMarker`, `GetMarker`, `GetSupplyVoltage`, `GetSupplyCurrent`, `Is5VFault`, `GetTempCelcius`, `GetTempFarenheit`
- DAC(디지털-아날로그 변환): `GetDacNumChannels`, `GetDacRanges`, `SetDacVoltages`, `GetDacVoltages`, `WriteDacBuffer`(기본 bufferAddress=0), `SetDacSchedule`, `StartDacSchedule`, `StopDacSchedule`, `GetDacStatus`
- ADC(아날로그-디지털 변환): `GetAdcNumChannels`, `GetAdcRanges`, `GetAdcVoltages`, 루프백·프리러닝 켜기/끄기, `SetAdcSchedule`(기본 bufferBaseAddress=4e6), `StartAdcSchedule`, `StopAdcSchedule`, `ReadAdcBuffer`, `GetAdcStatus`
- DOUT(디지털 출력): `GetDoutNumBits`, `SetDoutValues`(기본 bitMask=hex2dec('00FFFFFF')), `GetDoutValues`, 버튼 스케줄·백라이트 펄스 켜기/끄기, `WriteDoutBuffer`(기본 bufferAddress=8e6), `SetDoutSchedule`, `StartDoutSchedule`, `StopDoutSchedule`, 픽셀 모드·Vsync 모드 켜기/끄기, `GetDoutStatus`
- DIN(디지털 입력): `GetDinNumBits`, `GetDinValues`, 데이터 방향·출력·출력 강도 설정, 디바운스·루프백 켜기/끄기, `SetDinLog`(기본 bufferBaseAddress=12e6, numBufferFrames=1000), `StartDinLog`, `StopDinLog`, `ReadDinLog`, `GetDinStatus`
- TOUCHPixx(터치 패널): `EnableTouchpixx`([touchPanelMode=0]), `DisableTouchpixx`, `GetTouchpixxCoordinates`, `SetTouchpixxStabilizeDuration`, 로그 설정·시작·종료·읽기, 연속 모드 켜기/끄기, `GetTouchpixxStatus`
- 오디오 출력: `InitAudio`, `SetAudioVolume`([source=0]), `WriteAudioBuffer`(기본 bufferAddress=16e6), `GetAudioGroupDelay`, `SetAudioSchedule`, `StartAudioSchedule`, `StopAudioSchedule`, `GetAudioStatus`
- 마이크 입력: `SetMicrophoneSource`, 오디오 루프백 켜기/끄기, `GetMicrophoneGroupDelay`, `SetMicrophoneSchedule`(기본 bufferBaseAddress=20e6), `StartMicrophoneSchedule`, `StopMicrophoneSchedule`, `ReadMicrophoneBuffer`, `GetMicrophoneStatus`
- 비디오: `SetVideoMode`([mode=0]), `SetVideoGreyscaleMode`([mode=1]), CLUT 설정·투명색 모드, 수평 분할(MIRROR/SPLIT/AUTO), 수직 스테레오(NO_STEREO/STEREO/AUTO), 스테레오 눈 선택(1=왼쪽, 0=오른쪽), 블루라인·VESA 파형, 수평 오버레이, 픽셀 동기 라인, 스캐닝 백라이트, 리스캔 경고, 백라이트 강도, LCD 3D 60Hz, `GetVideoLine`, `GetVideoStatus`
- PROPixx 전용: DLP 시퀀스 프로그램, 천장 마운트·후면 투사, 3D 크로스토크, 램프 LED, 깨우기/재우기, LED 마스크, Quad4x3d, 회색 LED 전류
- PROPixx T-Scope 모드와 Gaze Contingent Display(GCD) 모드: 활성화·준비 요청·페이지 쓰기·스케줄·모드·프로그램 주소/오프셋/프로그램 설정, 쿼드·시프트·하드웨어 브리지·변환·소프트웨어 테스트 패턴
- 레지스터 캐시 읽기/쓰기: `RegWr`, `RegWrRd`, `RegWrVideoSync`, `RegWrRdVideoSync`, `RegWrPixelSync`(기본 timeout=255), `RegWrRdPixelSync`(기본 timeout=255)
- 기타: `StopAllSchedules`, `GetError`, `ClearError`, `Reset`, `ResetAll`

원문은 온도 명령을 `GetTempCelcius`, `GetTempFarenheit`로 적어요.
[역주] Celsius, Fahrenheit의 오타예요. 또 `RegWrRdPixelSync` 사용법 줄은 여는 따옴표가 빠져 있고, `SetVideoGreyscaleMode`의 Greyscale는 영국식 표기예요.
