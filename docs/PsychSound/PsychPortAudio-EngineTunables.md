# PsychPortAudio('EngineTunables') — 저수준 드라이버 파라미터 조회·설정

- 원문: https://psychtoolbox.org/docs/PsychPortAudio-EngineTunables
- 확인 날짜: 2026-12-23
- 번역 범위: 핵심 발췌·설명 재구성

```matlab
[oldyieldInterval, oldMutexEnable, lockToCore1, audioserver_autosuspend, workarounds] = PsychPortAudio('EngineTunables' [, yieldInterval][, MutexEnable][, lockToCore1][, audioserver_autosuspend][, workarounds]);
```

저수준 조정 가능(tuneable) 드라이버 파라미터를 반환하고, 선택적으로 설정해요.

값을 바꾸려면 드라이버가 유휴 상태여야 해요. 즉 열려 있는 오디오 장치가 없어야 해요. 이 파라미터들은 보통 기본값이 합리적으로 잡혀 있어서, 운영체제·사운드 하드웨어·드라이버의 버그나 결함을 우회하거나 아주 특이한 요구·구성이 있을 때만 바꿀 필요가 있어요. 뭘 하는지 알 때만, 아마도 Psychtoolbox 포럼이나 위키에 상담한 뒤에 건드리세요. 일부는 잘못 고르면 심각한 시스템 오작동을 일으킬 수 있어요.

- `yieldInterval`: 드라이버가 폴링(polling) 작업을 해야 할 때, 실패한 폴링 반복 사이에 CPU를 `yieldInterval`초 동안 놓아줘요. 유효 범위는 0.0~0.1초이고 기본값은 0.001초, 즉 1밀리초예요.
- `MutexEnable`: 내부 처리 스레드 사이의 경합(race-condition)을 막기 위한 드라이버 데이터 구조의 내부 뮤텍스 잠금을 켜거나(1) 꺼요(0). 기본값은 켜짐이에요. 심각하게 깨진 오디오 장치 드라이버나 시스템 구성을 우회할 때만 끄세요. 부작용이 있을 수 있고 그 자체로 온갖 오작동을 일으킬 수 있어요.
- `lockToCore1`: 더 이상 쓰지 않는(deprecated) 설정이에요. Microsoft Windows에서 모든 오디오 엔진 처리 스레드를 CPU 코어 1에 고정하는 것을 켜거나(1) 꺼요(0). 기본적으로는 일부 마이크로프로세서 클록과 Windows 자체의 버그로 인한 타임스탬프 문제를 피하려고 스레드를 코어 1에 고정해요. 시스템 클록에 버그가 없다고 확신하고 멀티코어 성능을 조금 더 얻고 싶으면 끌 수 있어요. 첫 오디오 장치를 처음 열기 전에 설정해야 하며, 그렇지 않으면 무시될 수 있어요. 현재 드라이버에서는 새 처리 방식이 구현돼 이 설정이 조용히 무시돼요.
- `audioserver_autosuspend`: PsychPortAudio가 동작하는 동안 PulseAudio 같은 데스크톱 오디오 서버를 자동으로 일시 중단하는 것을 켜거나(1) 꺼요(0). 기본값은 1, 즉 PsychPortAudio가 일하는 동안 중단시켜요. PulseAudio 같은 데스크톱 사운드 서버는 저수준 오디오 장치 접근과 저지연·고정밀 오디오 타이밍을 방해할 수 있어, PsychPortAudio 세션이 동작하는 동안 대기 상태로 전환하는 게 좋아요. 가끔은 그럴 필요가 없거나 바람직하지 않을 때도 있어서, 이 옵션으로 자동 중단을 막을 수 있어요.
- `workarounds`: 여러 우회책을 켜는 비트마스크예요. +1은 Pa_IsFormatSupported() 오류를 무시하고, +2는 Pa_IsFormatSupported()를 아예 호출하지 않아요.

> [역주] 원문은 "tuneable", "desireable", "bugfree"로 표기돼 있어요. 각각 tunable, desirable, bug-free의 오타로 보여요.

## 같이 보기
Open
