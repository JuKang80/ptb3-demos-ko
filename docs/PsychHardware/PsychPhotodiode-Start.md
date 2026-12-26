# PsychPhotodiode('Start') — 오디오 캡처 즉시 시작

- 원문: https://psychtoolbox.org/docs/PsychPhotodiode
- 확인 날짜: 2026-12-25
- 번역 범위: 메인 페이지 하위 함수 설명 (단독 페이지 미확인)

`startTime = PsychPhotodiode('Start', pdiode [, maxDurationSecs=3]);`

오디오 캡처를 즉시, 즉 시스템에서 가능한 최소 지연으로 시작해요. 반환값 `startTime`은 캡처가 실제로 시작됐거나 시작될 예정인 시점의 타임스탬프예요.

`maxDurationSecs`는 캡처 지속 시간의 상한을 정해요. 지정한 초가 지나면 캡처가 자동으로 멈추고, 생략하면 기본값 3초 동안 캡처해요.
