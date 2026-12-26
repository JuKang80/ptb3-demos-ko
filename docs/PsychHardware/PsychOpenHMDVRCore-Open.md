# PsychOpenHMDVRCore('Open') — OpenHMD VR HMD 연결 열기

- 원문: https://psychtoolbox.org/docs/PsychOpenHMDVRCore-Open
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성 (호출 구문과 설명 전부)

`[openhmdPtr, modelName, panelSizeX, panelSizeY, controllerTypes, controllerFlags] = PsychOpenHMDVRCore('Open' [, deviceIndex=0]);`

OpenHMD가 제어하는 VR HMD에 연결을 열고, 그 핸들인 `openhmdPtr`를 반환해요.

인덱스가 `deviceIndex`인 HMD를 열려고 시도하고, 생략하면 처음 감지된 HMD를 열어요. `deviceIndex`에 -1을 넘기면 에뮬레이션된 HMD를 열 수 있는데, 센서 입력은 제공하지 않지만 VR 소프트웨어의 기본 테스트와 디버깅은 가능해요.

반환된 핸들은 다른 하위 명령에 넘겨 장치를 조작하는 데 써요.

- `modelName` — OpenHMD 장치의 모델 이름 문자열이에요.
- `panelSizeX` — 픽셀 단위 가로 패널 해상도예요.
- `panelSizeY` — 픽셀 단위 세로 패널 해상도예요.
- `controllerTypes` — 현재 연결된 입력 컨트롤러를 설명하는 OVR.ControllerType_XXX 플래그의 비트 마스크예요.
- `controllerFlags` — 컨트롤러 기능의 비트 마스크로, +1은 회전 추적, +2는 위치 추적, +4는 햅틱 피드백이에요.

같이 보기: `GetCount`, `Close`
