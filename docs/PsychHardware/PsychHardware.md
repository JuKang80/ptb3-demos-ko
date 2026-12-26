# PsychHardware — 하드웨어 폴더 개요

- 원문: https://psychtoolbox.org/docs/PsychHardware
- 확인 날짜: 2026-12-23
- 번역 범위: 핵심 발췌·설명 재구성 (목록 전체를 옮기지 않고 계열별로 묶음)

컴퓨터 바깥 세계를 감지하고 제어하는 함수들의 폴더예요. 키보드·마우스는 PsychBasic을 보라고 안내하고, 그 밖의 USB 장치는 psychtoolbox.org/usb.html을 가리켜요.

## 계열별 구성

- 반응 박스: CedrusResponseBox(RB-x30), CMUBox(CMU·PST·Bitwhacker·fORP), PsychRTBox(RTBox), FORP(구식 FiberOpticResponsePad 지원).
- 색 측정: CMCheckInit·CMClose·MeasSpd·MeasXYZ, ColorCal2, OptiCAL, PR650Toolbox·PR655Toolbox·PR670Toolbox.
- 입력 장치 인덱스·터치: Gamepad, GetGamepadIndices, GetKeyboardIndices, GetMouseIndices, GetTouchDeviceIndices, GetTouchDeviceInfo, GetTouchValuators.
- 범용 입출력: PsychHID(HID 규격 USB 장치 읽기/쓰기), Daq 폴더(USB-1208FS·1408FS·1608FS, 1024LS는 미검증), FindSerialPort, GetNTP(NTP 서버 시간 조회).
- 기타 장치: DatapixxToolbox(VPixx), EyelinkToolbox(SR-Research 아이트래커), NetStation(EGI EEG), PsychPowerMate(Linux 전용 Griffin PowerMate 노브), PsychVRToolbox, HoritaTitler, PsychPhotodiode(포토다이오드로 자극 시작 시점 측정).
- Linux 설정 보조: XOrgConfCreator, XOrgConfSelector, nvstusb-extractfw.

[역주] 목록의 "gampads"는 gamepads의 오타예요. 또 Snd가 이 목록에 있지만 실제 소속은 PsychBasic으로 확인돼(2026-12-23) 인절미 담당에서는 제외했어요.
