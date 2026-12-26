# DatapixxAudioKey('TriggerLevel') — 오디오 시작 타임스탬프 트리거 수준 조회·설정

- 원문: https://psychtoolbox.org/docs/DatapixxAudioKey
- 확인 날짜: 2026-12-25
- 번역 범위: 메인 페이지 하위 함수 설명 (단독 페이지 미확인)

`oldLevel = DatapixxAudioKey('TriggerLevel' [, newLevel]);`

`DatapixxAudioKey('GetResponse')`에서 오디오 신호 시작 시점을 타임스탬프로 찍을 때 쓰는 트리거 임계 수준을 반환하고, 선택적으로 새 수준을 설정해요.

`oldLevel`은 현재/이전 수준이고, `newLevel`은 선택 인자인 새 수준이에요. 수준은 0~1 사이이며, 기본 수준은 최대 신호 세기의 10%에 해당하는 0.1이에요.
