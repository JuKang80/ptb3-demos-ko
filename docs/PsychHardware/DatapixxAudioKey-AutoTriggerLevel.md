# DatapixxAudioKey('AutoTriggerLevel') — 오디오 시작 트리거 수준 자동 선택

- 원문: https://psychtoolbox.org/docs/DatapixxAudioKey
- 확인 날짜: 2026-12-25
- 번역 범위: 메인 페이지 하위 함수 설명 (단독 페이지 미확인)

`DatapixxAudioKey('AutoTriggerLevel', silenceSecs);`

오디오 신호 시작 시점 타임스탬프용 트리거 임계 수준을 자동으로 골라요. 오디오 캡처가 시작된 뒤에는 실제 신호가 아니라 마이크·앰프 등의 잡음만 녹음되는 침묵 구간이 있어야 해요. 그 침묵 구간의 최소 길이를 `silenceSecs` 매개변수로 줘야 해요. 예를 들어 1.5는 녹음 시작 시점에 1.5초 동안 침묵이 보장된다는 뜻이에요.

녹음 중에는 이 침묵 구간을 이용해 최적의 트리거 수준을 계산해요. 그 수준은 침묵 구간에서 가장 큰 샘플보다 10% 큰 값이며, 이후에는 그 자동 선택 수준으로 `DatapixxAudioKey('TriggerLevel')`을 호출한 것처럼 트리거 수준으로 써요.
