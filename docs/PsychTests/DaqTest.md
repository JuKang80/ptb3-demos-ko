# DaqTest — Daq Toolbox 평가 테스트

- 원문: https://psychtoolbox.org/docs/DaqTest
- 확인 날짜: 2026-12-25
- 번역 범위: 핵심 발췌·설명 재구성

DaqTest는 특정 USB 데이터 수집 장치(daq)와 통신하는 Daq Toolbox를 평가해요. 대상은 Measurement Computing의 USB-1208FS예요. 원문은 이 daq 가격이 150달러이고, 아날로그 전압의 12비트 샘플링 입력·출력(입력 8개, 출력 2개)과 나사 단자로 꺼낸 디지털 입출력 라인 16개를 제공하며 "50kHz"를 내세운다고 적어요. 50kHz는 이론상 상한이고, 2005년 4월 18일 기준으로는 2kHz에 도달한다고 해요. USB-1208FS는 지갑 크기이고 USB 케이블로 전원을 공급받아요. Daq Toolbox는 PsychHID 확장을 통해 Matlab 안에서 이 장치를 완전히 제어할 수 있게 해요.

DaqTest는 USB-1208FS 펌웨어가 제공하는 모든 기능을 평가해요. 위험한 테스트 일부는 꺼져 있지만 모험심 있는 사용자가 다시 켤 수 있다고 해요. 각 기능의 간단한 설명은 DaqFunctions에 있어요.

PsychHID가 응답하지 않으면, 예를 들어 장치의 USB 커넥터를 뽑았다 다시 꽂은 뒤라면, MATLAB을 종료하고 다시 시작해 보라고 안내해요. 이렇게 하면 통신이 안정적으로 복원되는 것을 확인했다고 해요.

같이 보기: Daq, DaqFunctions, DaqPins, PsychHIDTest, PsychHID, PsychHardware, DaqDeviceIndex, DaqDIn, DaqDOut, DaqAIn, DaqAOut, DaqAInScan, DaqAOutScan

[역주] 원문의 Measurement Computing 링크는 `http://www.http://www.measurementcomputing.com/...`처럼 `http://`가 두 번 적혀 있어요. 또 같이 보기의 PsychHIDTest 단독 페이지는 404로 확인했어요(2026-12-25).
