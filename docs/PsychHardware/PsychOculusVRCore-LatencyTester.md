# PsychOculusVRCore('LatencyTester') — 지연 테스터 구동·조회

- 원문: https://psychtoolbox.org/docs/PsychOculusVRCore-LatencyTester
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성 (호출 구문과 설명 전부)

`result = PsychOculusVRCore('LatencyTester', oculusPtr, cmd);`

Oculus Rift DK2 장치 `oculusPtr`의 지연 테스터를 구동하거나 조회해요.

`cmd`는 명령 코드예요.

- 0 — 다음 테스트 그리기 색상을 0~255 범위의 `[r, g, b]` 벡터로 가져와요.
- 1 — 가장 최근 지연 테스트 결과를 초 단위 5개 성분 벡터 `latency`로 가져와요.

latency 성분이에요.

- `latency[1]` LatencyRender — 렌더 IMU 샘플과 스캔아웃 사이 마지막 시간(초)이에요.
- `latency[2]` LatencyTimewarp — 타임워프 IMU 샘플과 스캔아웃 사이 마지막 시간(초)이에요.
- `latency[3]` LatencyPostPresent — 수직 동기(Vsync)와 스캔아웃 사이 평균 시간(초)이에요.
- `latency[4]` ErrorRender — 렌더 예측 스캔아웃 시각의 마지막 오차(초)예요.
- `latency[5]` ErrorTimewarp — 타임워프 예측 스캔아웃 시각의 마지막 오차(초)예요.

cmd를 실행할 수 없으면 빈 결과 `[]`가 반환돼요.
