# PsychPortAudio('SetOpMode') — 장치 동작 모드 재정의·조회

- 원문: https://psychtoolbox.org/docs/PsychPortAudio-SetOpMode
- 확인 날짜: 2026-12-23
- 번역 범위: 핵심 발췌·설명 재구성

```matlab
oldOpMode = PsychPortAudio('SetOpMode', pahandle [, opModeOverride]);
```

열려 있는 오디오 장치 `pahandle`의 기본 동작 모드를 재정의(override)하고, 이전·현재 모드를 반환해요.

이 설정이 적용되려면 장치가 열려 있어야 하고 동작이 멈춰 있어야 해요. 멈춰 있지 않으면 강제로 멈춰요. 현재·이전 opMode는 선택 반환값 `oldOpMode`로 반환돼요.

`opModeOverride`는 선택적인 새 opMode예요. 장치를 열 때 초기 opMode는 PsychPortAudio('Open', ...)의 `mode` 파라미터로 정해지고, 생략하면 오디오 재생이 기본값이에요.

모드는 일정한 제약 안에서만 바꿀 수 있어요. 장치를 연 뒤에는 재생 모드에서 캡처 모드로, 또는 단방향(simplex)에서 전이중(full-duplex) 모드로 바꿀 수 없어요. 다른 특수 opMode 플래그는 바꿀 수 있어요. 예를 들어 opMode 값에 4를 더하거나 더하지 않는 것으로 전이중 장치의 실시간(소프트웨어 기반) 저지연 모니터링 모드를 켜고 끌 수 있어요.

장치가 열려 있는 동안 바꿀 수 없는 설정은 이 함수가 무시해요.

## 같이 보기
Start, Stop, RescheduleStart, Open, Close
