# PsychOpenXRCore('View2DParameters') — 2D 쿼드 뷰 매개변수 조회·지정

- 원문: https://psychtoolbox.org/docs/PsychOpenXRCore-View2DParameters
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성 (호출 구문과 설명 전부)

`[oldPosition, oldSize, oldOrientation] = PsychOpenXRCore('View2DParameters', openxrPtr, eye [, position][, size][, orientation]);`

OpenXR 장치 `openxrPtr`의 눈 `eye`에 대한 2D 쿼드 뷰 매개변수를 조회하거나 지정해요. 이런 2D 쿼드 뷰는 'Monoscopic'(양쪽 눈에 같은 뷰)이나 'Stereoscopic'(눈마다 뷰 하나) 모드에서 쓰이고, 스크립트가 'Stop'된 3D 모드에서 사용자가 투영 뷰 대신 이 2D 쿼드 뷰 사용을 요청한 경우에도 쓰여요.

현재 또는 이전 위치·크기 설정을 `oldPosition`과 `oldSize`로, 방향 설정을 쿼터니언(quaternion)으로 `oldOrientation`에 반환해요.

- `eye` (필수): 0 = 왼쪽 눈 또는 단안 뷰, 1 = 입체 모드의 오른쪽 눈이에요.
- `position` (선택): 참가자의 눈을 기준으로 한 가상 뷰스크린 중심의 3D 위치예요. 단위는 미터이고, 예를 들어 `[0, 0, -0.5]`이면 광축 기준 x·y 오프셋 0, 눈에서 0.5미터 떨어진 곳에 뷰 중심이 와요. 즉 뷰스크린 중심이 눈의 정면 응시 방향과 정렬되지만 화면은 0.5미터 거리에 떠 있어요. 비워 두거나(`[]`) 생략하면 위치는 바뀌지 않아요. 세션 시작 시 기본 위치는 중심에 있고 편안한 시청 거리만큼 떨어져 있어서, 양쪽 눈을 평행하게 하고 정면을 응시하면, 예를 들어 공간의 무한한 점을 볼 때처럼, 자극 이미지 중심이 응시 방향에 놓여요.
- `size` (선택): 가상 뷰스크린의 크기(미터)예요. 예를 들어 `[0.8, 1]`이면 겉보기 너비 0.8미터, 높이 1미터예요. 생략하거나 비워 두면(`[]`) 크기는 바뀌지 않아요. 기본 크기는 높이 1미터이고, 너비는 스크립트가 그리는 Psychtoolbox 온스크린 창의 종횡비를 유지하도록 조정돼서, 그린 원이 타원이 아니라 실제로 원형이에요.
- `orientation` (선택): 공간에서의 방향을 인코딩한 4성분 쿼터니언 벡터 `[rx, ry, rz, rw]`예요. 또는 z축 회전 각도를 도(degree) 단위 스칼라로 줄 수도 있어요. 예를 들어 23이면 광축·시선 축을 중심으로 23도 회전해요.

[역주] 원문에 "Iow."라고 적혀 있어요. "iow."(in other words)의 대문자 표기로 보여요. 또 "ie."에는 마침표가 하나 빠져 있어요.

같이 보기: ViewType
