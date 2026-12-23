# DaqFunctions — Daq 툴박스 함수 목록

- 원문: https://psychtoolbox.org/docs/DaqFunctions
- 확인 날짜: 2026-12-23
- 번역 범위: 핵심 발췌·설명 재구성 (함수 목록 전체)

Daq 툴박스 함수 목록이에요.

아날로그 입출력 명령:
- DaqAIn — 아날로그 입력 읽기
- DaqAInScan — 아날로그 채널 스캔
- DaqAInStop — 입력 스캔 중지
- DaqAInScanBegin — 샘플링 시작
- DaqAInScanContinue — 샘플링 계속: Mac OS에서 PsychHID로 데이터 전송
- DaqAInScanEnd — 샘플링 종료: 데이터 반환
- DaqALoadQueue — 채널 게인 설정
- DaqAOut — 아날로그 출력 쓰기
- DaqAOutScan — 클럭 기반 아날로그 출력
- DaqAOutStop — 출력 스캔 중지

디지털 입출력 명령:
- DaqDConfigPort — 디지털 포트 설정
- DaqDIn — 디지털 포트 읽기
- DaqDOut — 디지털 포트 쓰기
- DaqDConfigPortBit — 개별 포트 비트 설정
- DaqDReadBit — 디지털 포트에서 비트 하나 읽기
- DaqDWriteBit — 디지털 포트에 비트 하나 쓰기

기타 명령:
- DaqDeviceIndex — 장치 참조 얻기
- DaqFind — 장치가 하나만 연결됐을 때만 DeviceIndex 반환
- DaqBlinkLED — LED 깜빡이게 하기
- DaqCInit — 카운터 초기화
- DaqCIn — 카운터 읽기
- DaqGetAll — 아날로그·디지털 입력값 전체 가져오기
- DaqGetStatus — 장치 상태 가져오기
- DaqReset — 장치 리셋
- DaqSetCal — CAL 출력 설정
- DaqCalibrateAIn — 1608 전용, 교정 데이터 측정·저장
- DaqSetSync — 동기 설정
- DaqSetTrigger — 외부 트리거 설정

메모리 명령:
- DaqMemRead — 메모리 읽기
- DaqMemWrite — 메모리 쓰기
- DaqReadCode — 프로그램 메모리 읽기
- DaqPrepareDownload — 프로그램 메모리 다운로드 준비
- DaqWriteCode — 프로그램 메모리 쓰기
- DaqWriteSerialNumber — 장치에 새 일련번호 쓰기

같이 보기: Daq, DaqTest, DaqPins, DaqCalls, DaqCodes, DaqDeviceIndex, DaqDIn, DaqDOut, DaqAIn, DaqAOut, DaqAInScan, DaqAOutScan.
