# PsychOpenXRCore('Open') — OpenXR 장치 연결 열기

- 원문: https://psychtoolbox.org/docs/PsychOpenXRCore-Open
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성 (호출 구문과 설명 전부)

`[openxrPtr, modelName, runtimeName, hasEyeTracking, hasHandTracking] = PsychOpenXRCore('Open' [, deviceIndex=0]);`

OpenXR 장치에 연결을 열고 그 핸들 `openxrPtr`를 반환해요.

인덱스 `deviceIndex`인 장치를 열려고 시도하고, 생략하면 처음 감지된 장치를 열어요. 현재 OpenXR-1은 장치 하나만 지원하므로 이 인덱스는 지금으로서는 불필요하고, 유효한 값은 0뿐이에요.

반환된 핸들은 다른 하위 명령에 넘겨 장치를 조작하는 데 써요.

- `modelName` — OpenXR 장치의 모델 이름 문자열이에요.
- `runtimeName` — OpenXR 런타임의 이름이에요.
- `hasEyeTracking` — 시선 추적 지원 수준이에요. 0 = 없음, 1 = 기본이에요.
- `hasHandTracking` — 손 추적 지원 수준이에요. 0 = 없음, 1 = 기본이에요.

같이 보기: GetCount, Close
