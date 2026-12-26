# DaqCalls — Daq 툴박스 함수별 호출 예시 목록

- 원문: https://psychtoolbox.org/docs/DaqCalls
- 확인 날짜: 2026-12-23
- 번역 범위: 핵심 발췌·설명 재구성 (함수 목록과 동작 여부는 원문 표기 그대로)

Daq 툴박스의 각 함수 예시를 모아 둔 문서예요. 괄호 안은 원문이 표시한 동작 여부예요.

아날로그 입출력 명령:

- DaqAIn — 아날로그 입력 읽기 (동작함)
- DaqAInScan — 아날로그 채널 스캔 (동작함)
- DaqAInStop — 입력 스캔 중단 (동작함)
- DaqAInScanBegin — 샘플링 시작 (동작함)
- DaqAInScanContinue — 샘플링 계속: Mac OS에서 PsychHID로 데이터 전송 (동작함)
- DaqAInScanEnd — 샘플링 종료: 데이터 반환 (동작함)
- DaqALoadQueue — 채널 게인 설정 (동작함)
- DaqAOut — 아날로그 출력 쓰기 (1608FS에서는 동작 안 함 — 아날로그 출력 없음)
- DaqAOutScan — 클록 기반 아날로그 출력 (1608FS에서는 동작 안 함)
- DaqAOutStop — 출력 스캔 중단 (1608FS에서는 동작 안 함)

디지털 입출력 명령:

- DaqDConfigPort — 디지털 포트 설정 (동작함)
- DaqDIn — 디지털 포트 읽기 (동작함)
- DaqDOut — 디지털 포트 쓰기 (동작함)
- DaqDConfigPortBit — 개별 포트 비트 설정 (1608FS에서만 동작; 물리적 입력이 설정을 덮어쓰니 주의)
- DaqDReadBit — 디지털 포트 단일 비트 읽기 (1608FS에서만 동작)
- DaqDWriteBit — 디지털 포트 단일 비트 쓰기 (1608FS에서만 동작)

기타 명령:

- DaqDeviceIndex — 장치 참조 얻기 (동작함)
- DaqFind — 장치가 하나만 연결됐을 때 그 DeviceIndex 반환 (동작함)
- DaqBlinkLED — LED 깜빡이기 (동작함)
- DaqCInit — 카운터 초기화 (동작함)
- DaqCIn — 카운터 읽기 (동작함)
- DaqGetAll — 모든 아날로그·디지털 입력값 가져오기 (1608FS에서는 동작 안 함)
- DaqGetStatus — 장치 상태 가져오기 (동작함)
- DaqReset — 장치 리셋 (어느 정도 동작함)
- DaqSetCal — CAL 출력 설정 (동작함)
- DaqCalibrateAIn — 입력/출력 비교 후 보정 데이터를 파일에 쓰기 (1608FS 전용)
- DaqSetSync — 동기화 설정 (동작함)
- DaqSetTrigger — 외부 트리거 설정 (동작함)

메모리 명령:

- DaqMemRead — 메모리 읽기 (동작함)
- DaqMemWrite — 메모리 쓰기 (동작함)
- DaqReadCode — 프로그램 메모리 읽기 (동작함)
- DaqPrepareDownload — 프로그램 메모리 다운로드 준비 (동작함)
- DaqWriteCode — 프로그램 메모리 쓰기 (충분히 테스트되지 않음). 1608에서는 아직 아무도 쓰지 않은 DaqUpdateCode 함수와 함께가 아니면 아마 동작할 수 없어요.
- DaqWriteSerialNumber — 장치에 새 일련번호 쓰기 (충분히 테스트되지 않음)

같이 보기: Daq, DaqFunctions, DaqCodes, DaqPins, DaqHelp.
