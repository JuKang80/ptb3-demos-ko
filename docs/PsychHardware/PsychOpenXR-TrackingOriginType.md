# PsychOpenXR('TrackingOriginType') — 트래킹 원점 유형 조회·설정

- 원문: https://psychtoolbox.org/docs/PsychOpenXR
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성 (메인 페이지의 해당 하위 명령 설명 전부, 단독 페이지 존재는 미확인)

`oldType = PsychOpenXR('TrackingOriginType', hmd [, newType]);`

OpenXR 장치 `hmd`의 트래킹 원점 유형을 지정해요. 현재 트래킹 원점 유형을 `oldType`으로 반환해요. 선택적으로 새 트래킹 원점 유형을 `newType`으로 지정할 수 있어요.

유형은 다음 중 하나여야 해요.

- 0 = 원점이 눈 높이(장치 높이)에 있어요.
- 1 = 원점이 바닥 높이에 있어요.

눈 높이나 바닥 높이는 센서 보정 중 시스템이 정하며, OpenXR GUI 제어 애플리케이션의 안내를 받을 수 있어요.
