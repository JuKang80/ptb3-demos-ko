# PsychPhotodiode('TriggerLevel') — 트리거 임계 수준 조회·설정

- 원문: https://psychtoolbox.org/docs/PsychPhotodiode
- 확인 날짜: 2026-12-25
- 번역 범위: 메인 페이지 하위 함수 설명 (단독 페이지 미확인)

`oldLevel = PsychPhotodiode('TriggerLevel', pdiode [, newLevel]);`

`PsychPhotodiode('GetResponse')`에서 신호 시작 시점 타임스탬프를 찍는 데 쓰는 트리거 임계 수준의 기존 값을 돌려주고, 선택적으로 새 수준을 설정해요.

[역주] 원문은 이 수준이 'GetResponse' 타임스탬프에 쓰인다고 적지만, 이 페이지에 정의된 하위 함수는 'WaitSignal'이에요. 어느 쪽이 맞는지는 미확인으로 남겨요.

`oldLevel`은 현재 수준이자 기존 수준이에요. `newLevel`은 선택적인 새 수준이에요. 수준은 0에서 1 사이이며, 기본값은 최대 신호 강도의 10%에 해당하는 0.1이에요.
