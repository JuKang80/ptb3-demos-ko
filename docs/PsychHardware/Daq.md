# Daq — USB 데이터 수집 장치 툴박스 개요

- 원문: https://psychtoolbox.org/docs/Daq
- 확인 날짜: 2026-12-23
- 번역 범위: 핵심 발췌·설명 재구성 (가격·성능 수치는 원문 작성 시점 기준)

USB-1024LS, USB-1208FS, USB-1408FS, USB-1608FS 데이터 수집 장치를 제어하는 툴박스예요. Measurement Computing의 USB-1208FS와 통신하는 함수 모음으로, 원문 기준으로 150달러에 아날로그 전압 12비트 샘플링 입력 8개·출력 2개와 디지털 입출력 16라인을 나사 단자로 제공해요. "50kHz"는 이론상 상한이고 2005년 4월 18일 기준 실제 도달치는 2kHz였어요(DaqTest 참조). 지갑 크기이고 USB 케이블로 전원을 공급받으며, PsychHID 확장을 통해 MATLAB이나 Octave 안에서 완전히 제어해요.

USB-1208FS 펌웨어 명령마다 Daq M 파일이 하나씩 있고(DaqFunctions 참조), 사용을 돕는 파일이 몇 개 더 있어요. 플랫폼·장치 의존성은 두 층으로 거의 완벽히 분리돼 있어요. C로 쓴 PsychHID MEX 파일은 플랫폼에 강하게 의존하지만 특정 HID 규격 장치에는 의존하지 않고 범용 HID 명령을 제공해요(HID는 장치와 호스트의 통신 프로토콜을 정한 USB 클래스예요). Daq M 파일은 USB-1208FS 전용이지만 플랫폼과 무관해서, PsychHID 확장이 제공되는 다른 컴퓨터의 MATLAB·Octave에서도 그대로 돌아가요. 다른 HID 규격 장치를 지원하는 새 M 파일을 쓸 때 Daq 툴박스를 모델로 삼으면 좋겠다는 게 원문의 바람이에요.

응답이 없을 때: 장치를 뽑았다 다시 꽂은 뒤처럼 PsychHID가 응답하지 않으면 MATLAB이나 Octave를 종료했다 다시 시작해 보세요. 보통 통신이 reliably 복원돼요.

Linux에서는 root 없이(root 로그인이나 sudo 없이) 쓰려면 PsychLinuxConfiguration 스크립트를 한 번 실행해야 해요. DownloadPsychtoolbox, UpdatePsychtoolbox, SetupPsychtoolbox 실행 때 자동으로 이뤄지지만, 그 방법으로 설치하지 않았다면 수동으로 실행해야 해요. 그 뒤 장치를 뽑았다 다시 꽂으면 비root 접근이 돼요.

2007년 11월부터 2008년 1월까지 USB-1608FS로 테스트했어요. 두 장치 사이에는 디지털 입출력 포트 1개 대 2개, 1608에는 아날로그 출력 포트가 없다는 등 상당한 하드웨어 차이가 있지만 명령 코드는 대부분 같아 소프트웨어를 많이 공유해요. 2011년 8월부터는 PsychHID가 해당 플랫폼에 제공되면서 MS-Windows와 GNU/Linux에서도 동작해요.

같이 보기: DaqFunctions, DaqTest, PsychHIDTest, PsychHID, PsychHardware, DaqPins, DaqCalls, DaqCodes, DaqDeviceIndex, DaqFind, DaqDIn, DaqDOut, DaqAIn, DaqAOut, DaqAInScan, DaqAOutScan.
