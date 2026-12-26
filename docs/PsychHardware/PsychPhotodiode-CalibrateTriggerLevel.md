# PsychPhotodiode('CalibrateTriggerLevel') — 트리거 임계 수준 자동 보정

- 원문: https://psychtoolbox.org/docs/PsychPhotodiode
- 확인 날짜: 2026-12-25
- 번역 범위: 메인 페이지 하위 함수 설명 (단독 페이지 미확인)

`newLevel = PsychPhotodiode('CalibrateTriggerLevel', pdiode [, window][, triggerMult]);`

신호 시작 시점 타임스탬프용 트리거 임계 수준을 자동으로 보정해요. 찾은 트리거 수준을 `newLevel`로 돌려줘요.

## 선택 인자 `window`(온스크린 창 핸들)를 생략하면

포토다이오드가 검은색·배경색의 대기 화면을 향하고 있다고 가정하고 신호를 3초 캡처해요. 거기서 최적의 트리거 수준을 계산해 지정하는데, 기록된 "어둠" 블록에서 가장 밝은 샘플보다 `triggerMult`배 높은 값이에요. 그 수준을 `PsychPhotodiode('TriggerLevel')`을 그 자동 선택 수준으로 부른 것처럼 사용해요.

`triggerMult`를 생략하면 기본값은 20이에요.

## 선택 인자 `window`(온스크린 창 핸들)를 주면

먼저 창을 완전히 검게 만들고 "어둠"을 3초 캡처해 검은색에서의 최대 신호를 계산해요. 다음으로 창을 완전히 밝은 흰색으로 만들고 "밝음"을 3초 캡처해 흰색 최대 신호를 계산해요. 그다음 창은 다시 어두워지고, 최적의 트리거 수준은 어두운 최대 신호와 흰색 최대 신호의 가중 평균으로 계산되며 `triggerMult`가 0.0에서 1.0 사이의 가중치를 정해요. `triggerMult`를 생략하면 기본값은 무난한 값인 0.5예요.
