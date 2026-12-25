# PsychOculusVRCore('Open') — Oculus VR HMD 연결 열기

- 원문: https://psychtoolbox.org/docs/PsychOculusVRCore-Open
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성 (호출 구문과 설명 전부)

`[oculusPtr, modelName] = PsychOculusVRCore('Open' [, deviceIndex=0]);`

Oculus VR HMD에 연결을 열고 그 핸들 `oculusPtr`을 반환해요.

호출은 인덱스 `deviceIndex`의 HMD를 열려고 시도하고, `deviceIndex`를 생략하면 처음 감지된 HMD를 열어요. `deviceIndex`로 -1을 넘기면 에뮬레이션된 HMD를 열 수 있어요. 센서 입력은 제공하지 않지만, 그래도 VR 소프트웨어의 기본 테스트와 디버깅은 가능해요.

반환된 핸들은 다른 하위 함수에 넘겨 장치를 조작하는 데 쓸 수 있어요.

- `modelName` — 두 번째 반환 인자로, Oculus 장치의 모델 이름 문자열을 반환해요.

같이 보기: GetCount, Close
