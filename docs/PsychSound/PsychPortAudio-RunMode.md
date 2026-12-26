# PsychPortAudio('RunMode') — 장치 실행 모드 설정·조회

- 원문: https://psychtoolbox.org/docs/PsychPortAudio-RunMode
- 확인 날짜: 2026-12-23
- 번역 범위: 핵심 발췌·설명 재구성

```matlab
oldRunMode = PsychPortAudio('RunMode', pahandle [,runMode]);
```

장치 `pahandle`의 일반 실행 모드를 `runMode`로 설정하고, 이전 runMode를 반환해요.

이 설정이 적용되려면 장치가 열려 있어야 하고, 설정을 바꾸려면 재생이 멈춰 있어야 해요. 재생이 멈춰 있지 않으면 강제로 멈춰요. 슬레이브 장치에서는 runMode 변경이 지원되지 않아요. 현재·이전 runMode는 선택 반환값 `oldRunMode`로 반환돼요.

`runMode`는 선택적인 새 실행 모드예요. 장치를 열 때 runMode 기본값은 1이에요.

- 모드 0: 오디오 재생이 끝나면 오디오 하드웨어와 모든 내부 처리가 완전히 멈춰요. 시스템 자원 사용(하드웨어와 연산 시간 모두)이 줄지만, 다른 소리 재생을 위해 장치를 다시 `Start`할 때 지연이 조금 길어질 수 있어요. 예를 들어 소리 순서를 재생할 때 그래요.
- `runMode` 1: 오디오 재생이 끝나도 오디오 하드웨어와 처리가 꺼지지 않고, 모든 것이 "핫 스탠바이" 상태로 활성 상태를 유지해요. `RescheduleStart` 함수로 소리 재생을 매우 빠르게(낮은 지연으로) 다시 시작할 수 있어요. 단점은 소리가 재생되지 않을 때도 시스템 자원을 계속 쓴다는 거예요.

> [역주] 원문은 "ressource"로 두 번 표기돼 있어요. resource의 오타로 보여요.

원문은 앞으로 다른 runMode 설정이 나올 수 있다고 덧붙여요.

## 같이 보기
Start, Stop, RescheduleStart
