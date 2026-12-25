# PsychOpenXRCore('ReferenceSpaceType') — 기준 공간(reference space) 종류 지정

- 원문: https://psychtoolbox.org/docs/PsychOpenXRCore-ReferenceSpaceType
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성 (호출 구문과 설명 전부)

`[oldType, spaceSize] = PsychOpenXRCore('ReferenceSpaceType', openxrPtr [, newType]);`

OpenXR 장치 `openxrPtr`의 기준 공간 종류를 지정해요.

현재 기준 공간의 현재 종류를 `oldType`으로 반환해요. 선택적으로 새 기준 공간 종류를 `newType`으로 지정할 수 있어요. 이 숫자는 OpenXR이나 그 확장 중 하나가 정의한 기준 공간 종류 중 하나예요. OpenXR 사양의 "Reference Spaces" 절을 보세요.

흔한 종류는 다음과 같고, 모든 런타임이 지원하는 것은 1과 2뿐이에요.

- 1 = 원점이 눈높이에 있고 머리에 고정됨 == `XR_REFERENCE_SPACE_TYPE_VIEW`
- 2 = 원점이 런타임이 정의한 로컬 추적 공간 원점에 있음 == `XR_REFERENCE_SPACE_TYPE_LOCAL`
- 3 = 원점이 평평한 직사각형 스테이지 추적 공간의 바닥 높이에 있음 == `XR_REFERENCE_SPACE_TYPE_STAGE`
- 1000038000 = 큰 추적 영역용 무한 공간 == `XR_REFERENCE_SPACE_TYPE_UNBOUNDED_MSFT`

종류 2와 3의 원점은 설정 GUI 애플리케이션이나 구성 파일 같은 OpenXR 런타임별 세계·센서 보정 과정에서 시스템이 정의해요.

`spaceSize`는 기준 공간 보행 영역의 너비와 높이(미터)를 담은 `[width, height]` 벡터예요. 이 영역은 x축과 y축에 변이 정렬된 직사각형이고, 공간의 원점이 직사각형의 중심이에요. 이 직사각형은 장애물이 없고 추적되는 영역을 정의하므로, XR 세션 중 참가자가 의미 있게 또 안전하게 걸을 수 있어요. 이 정보를 얻을 수 없으면 빈 `[]`인 `spaceSize`를 반환해요.

같이 보기: GetTrackingState, GetInputState
