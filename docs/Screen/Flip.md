# Screen('Flip') — 버퍼를 바꾸고 타임스탬프 받기

> 📘 원문 번역본: [Screen('Flip') — 원문 충실 번역](../../docs-full-ko/Screen/Flip.md)

- 원문: https://psychtoolbox.org/docs/Screen-Flip
- 확인 날짜: 2026-12-22
- 번역 범위: 핵심 발췌·설명 재구성

```matlab
[VBLTimestamp, StimulusOnsetTime, FlipTimestamp, Missed, Beampos] = ...
    Screen('Flip', windowPtr [, when] [, dontclear] [, dontsync] [, multiflip]);
```

## 하는 일
앞·뒤 디스플레이 표면을 수직 귀선(vertical retrace)에 동기해 바꾸고, 완료 타임스탬프를 돌려줘요.

## 인자
- `windowPtr`: 내용을 보여 줄 온스크린 창의 ID예요.
- `when`: 0(기본값)이면 다음 가능한 귀선에 Flip해요. 0보다 크면 시스템 시각 `when`에 도달한 뒤 첫 귀선에 Flip해요. 즉 정각이 아니라 그 이후 첫 프레임 경계예요.
- `dontclear`: 기본값 0은 Flip 뒤 프레임버퍼를 배경색으로 지워요. 1이면 지우지 않아 점진적 그리기가 가능해요. 2면 Flip 뒤 버퍼를 건드리지 않아 상태가 정의되지 않으니, 버퍼 준비를 직접 책임져야 해요.
- `dontsync`: 기본값 0은 수직 귀선(vertical retrace)에 동기하고 Flip이 끝날 때까지 스크립트를 멈춰요. 1이면 자극 시작 시점은 동기화하되 기다리지 않고 즉시 반환하며, 반환 타임스탬프는 전부 무효예요. 2면 기다리거나 동기하지 않고 즉시 보여 줘요.
- `multiflip`: 기본값 0. 0보다 크면 지정한 창만이 아니라 모든 온스크린 창을 Flip해요. 다중 디스플레이 스테레오 같은 구성에서 시작 시점을 맞출 때 써요.

## 반환값
- `VBLTimestamp`: 실제 Flip이 일어난 시스템 시각(초)의 고정밀 추정치예요.
- `StimulusOnsetTime`: 자극 시작 시점의 추정치예요.
- `FlipTimestamp`: Flip 실행이 끝난 시점의 타임스탬프예요. `FlipTimestamp - VBLTimestamp`로 Flip 실행에 걸린 시간을 추정할 수 있어요. EEG·fMRI 트리거나 소리 시작을 귀선에 맞출 때 타이밍 오차 감을 잡는 데 써요.
- `Missed`: 음수면 제시 마감을 지킨 것, 양수면 놓친 거예요. 자동 판정은 거짓 양성과 거짓 음성이 있을 수 있어 완벽하지 않아요.
- `Beampos`: 측정 시점의 스캔 빔 위치예요. 일부 환경에서만 되고, -1이나 0이 계속 나오면 미지원이에요.

## 주의
Vulkan 백엔드(HDR·VRR·고비트 깊이)나 VR/AR/MR/XR 디스플레이에서는 타임스탬프가 추정치로만 돌아오고, `Missed`는 의미가 없거나 믿을 수 없어요. 표준 디스플레이 모드에서만 원래 의미대로 읽으세요.
