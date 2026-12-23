# Eyelink — EyelinkToolbox 메인 함수와 하위 명령 목록

- 원문: https://psychtoolbox.org/docs/Eyelink
- 확인 날짜: 2026-12-23
- 번역 범위: 핵심 발췌·설명 재구성 (하위 명령은 그룹별 대표만, 전체 목록은 원문 참조)

EyelinkToolbox의 메인 함수예요. 일반 안내는 `help Eyelink`, 특정 하위 명령 설명은 명령 뒤에 물음표를 붙여 확인해요(예: `Eyelink('Initialize?')` 또는 `Eyelink Initialize?`). 버그를 발견하면 포럼에 보고하라고 안내해요.

하위 명령 그룹은 대략 이렇게 나뉘어요.

- 연결: Initialize, InitializeDummy, IsConnected, SetAddress, Shutdown, Verbosity, TestSuite
- 파일: OpenFile, CloseFile, ReceiveFile, SendFile
- 캘리브레이션: StartSetup, DriftCorrStart, ApplyDriftCorr, TargetCheck, AcceptTrigger, CalMessage
- 기록·데이터 취득: StartRecording, Stoprecording, CheckRecording, EyeAvailable, NewFloatSampleAvailable, NewestFloatSample, NewestFloatSampleRaw, GetNextDataType, GetFloatData, GetFloatDataRaw, GetQueuedData
- 통신 기타: ButtonStates, Command, Message, SendKeyButton, TrackerTime, TimeOffset, RequestTime, ReadTime, TrackerMode, ReadFromTracker
- 그 밖: WaitForModeReady, ImageModeDisplay, CurrentMode, CalResult, SetOfflineMode, GetTrackerVersion, ImageTransfer, EDKVersion, 속도·가속도 계산(CalculateOverallVelocityAndAcceleration 등)

기본값이 적힌 항목으로는 OpenFile의 `dontOpenExisting=0`, StartSetup의 `stype=0`, DriftCorrStart의 `dtype=0, dodraw=1, allow_setup=0`, ImageTransfer의 위치·크기 인자 기본값 0이 있어요.

Octave와 MATLAB 안에서 안구 운동 실험을 만들고 SR-Research Eyelink 시선 추적기를 제어하는 툴박스로, Psychtoolbox에 통합돼 그래픽과 소리는 Psychtoolbox 함수를 써요. 쓰려면 SR-Research 런타임 라이브러리와 EyeLink Developers Kit가 필요하고, 지원 정보·소프트웨어 다운로드를 위해 sr-support.com 무료 계정 등록을 안내해요.

함수 목록의 대괄호(예: [remport])는 행렬이 아니라 선택 인자 표시이며, 선택 인자는 앞의 것을 건너뛰지 않고 순서대로 넣어야 해요. 예제는 EyelinkDemos 폴더, 추가 정보는 EyelinkToolbox/contents.m을 보라고 해요.

[역주] 원문의 "ceate"는 create, "downlaods"는 downloads의 오타예요. 하위 명령 전체 목록과 각 기본값의 의미는 원문에서 직접 확인한 범위까지만 적었고, 나머지는 미확인이에요.
