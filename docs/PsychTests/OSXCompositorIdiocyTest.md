# OSXCompositorIdiocyTest — OSX 컴포지터 간섭 테스트

- 원문: https://psychtoolbox.org/docs/OSXCompositorIdiocyTest
- 확인 날짜: 2026-12-25
- 번역 범위: 핵심 발췌·설명 재구성

```matlab
OSXCompositorIdiocyTest([testScreen=max][, distractorScreen])
```

OSX 데스크톱 컴포지터가 디스플레이의 전체 화면 창에서 `Screen('Flip')`을 방해하는지, 특히 이중 디스플레이·이중 창 구성에서 테스트해요.

`testScreen`에서 흑백 Flip을 300번 수행하고, 선택적으로 `distractorScreen`에 전체 화면 창을 연 뒤(그 창은 아무것도 하지 않아요) `testScreen`에서 흑백 Flip 300번을 반복해요. "PASS I"과 "PASS II" 모두에서 흑백 깜빡임이 보여야 해요. 깜빡임이 보이면 좋은 신호지만 타이밍이 전부 괜찮다는 보장은 아니에요. "PASS I"에서 깜빡임이 없으면 시스템 Flip 구현이 완전히 망가진 거라 타이밍 민감 시각 자극에 권장하지 않아요. "PASS I"에서는 깜빡이는데 방해 창이 열린 "PASS II"에서는 안 깜빡이면 단일 디스플레이 자극은 괜찮을 수 있어도 이중 디스플레이(예: 양안, 입체, stereoMode 10) 자극은 제시 타이밍과 타임스탬핑이 망가진 거예요.

이 테스트는 이중 버퍼 창의 두 버퍼를 번갈아 보여 줘요. 한 버퍼는 검게, 다른 버퍼는 희게 채워요. 운영체제와 그래픽 하드웨어가 페이지 플리핑으로 `Screen('Flip')`을 실행하면 깜빡임이 보이고 시각 자극 타이밍과 타임스탬핑이 연구 수준이어야 해요. 다만 페이지 플리핑이 아니어도 데스크톱 컴포지터가 삼중 버퍼 구성으로 동작하면 깜빡임이 보일 수 있어서, 이 테스트 성공이 타이밍 문제에서 안전하다는 100% 증거는 아니에요. 깜빡임이 안 보이면 데스크톱 컴포지터나 복사 스왑이 동작 중이라 제시 타이밍과 타임스탬프를 믿을 수 없어요.

원문 기준 알려진 사례로, AMD 그래픽 하드웨어의 OSX 10.8.5는 단일 창·단일 디스플레이 시각 자극에서는 제대로 동작하지만 이중 창 자극에서는 아니에요. 이 이중 디스플레이 OSX 버그는 `Screen('Preference','ConserveVRAM', x)` 설정을 x = 16384나 x = 8192로 적용하면 해결되거나 우회될 수 있다는 징후가 있지만 100% 확실하지는 않아요. NVidia 그래픽 하드웨어의 OSX 10.9–10.10은 어떤 구성에서도 제대로 동작하지 않아요.

원본 파일은 `Psychtoolbox/PsychTests/OSXCompositorIdiocyTest.m`이에요.

[역주] 원문은 "brokeness", "systems flip", "successfull"로 적어요. brokenness, system's flip, successful의 표기예요.
