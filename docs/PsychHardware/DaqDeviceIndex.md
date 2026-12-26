# DaqDeviceIndex — 연결된 Daq 장치 목록 반환

- 원문: https://psychtoolbox.org/docs/DaqDeviceIndex
- 확인 날짜: 2026-12-23
- 번역 범위: 핵심 발췌·설명 재구성

`daq = DaqDeviceIndex([DeviceName][, ShowInterfaceNumberWarning=1])` — USB-1024LS, -1208FS, -1408FS, -1608FS daq를 모두 나열해 돌려줘요.

주의: GNU/Linux와 MS-Windows에서는 잘 동작하지만 Apple OSX에서는, 특히 DAQ 장치가 여러 개 연결됐을 때 매우 불안정해요. 차라리 적절한 daq 인덱스를 추측하는 편이 나을 수 있어요.

기술 노트: PsychHID('Devices')를 호출하면 USB-1208FS/1408FS 박스 하나가 같은 일련번호를 공유하는 HID "장치" 네 개로 나타나요. 인터페이스 0, 1, 2, 3이며 보통 장치 목록에 역순으로 나타나요. 거의 모든 명령은 인터페이스 0만 쓰므로, 이 함수는 인터페이스 0을 골라 전체를 대표하게 해요. 모든 Daq 루틴은 인터페이스 0 장치만 지정자로 받기를 기대하고, 다른 인터페이스에 접근해야 하는 소수 루틴은 자동으로 처리해요.

추가 설명: 위 설명은 1208FS와 1408FS에는 맞지만 1608FS에는 맞지 않아요. Leopard에서 PsychHID가 찾는 1608FS 장치 수는 다섯에서 일곱까지 들쭉날쭉한데, 올바른 인터페이스 수는 일곱으로 보여요. 1208FS와 마찬가지로 대부분 통신은 인터페이스 0으로 이뤄지지만, DaqAInScan처럼 데이터를 수집할 때는 출력이 인터페이스 1부터 6을 거쳐요. PsychHID의 인터페이스 열거가 불안정해서, 장치 열거가 제대로 끝나려면 이 함수를 여러 번 실행해야 할 수 있어요(사이에 DaqReset 호출과 아마 "clear PsychHID"도 필요해요). DaqTest에서 1608을 테스트하려는데 이 함수가 올바른 인터페이스 수를 돌려주지 않으면 사용자에게 경고하므로, 그 경고를 억제하는 플래그로 두 번째 선택 인자를 추가했어요.

같이 보기: Daq, DaqFunctions, DaqPins, DaqTest, PsychHIDTest, DaqFind, DaqDIn, DaqDOut, DaqAIn, DaqAOut, DaqAInScan, DaqAOutScan.
