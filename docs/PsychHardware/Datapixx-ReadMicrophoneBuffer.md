# Datapixx('ReadMicrophoneBuffer') — 오디오 입력 버퍼 데이터 읽기

> 📘 원문 번역본: [Datapixx('ReadMicrophoneBuffer') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Datapixx-ReadMicrophoneBuffer.md)

Datapixx 내부 획득 버퍼에 녹음된 오디오 입력 데이터를 로컬 호스트로 올려받는 하위 명령입니다.

## 자주 쓰는 예시

```matlab
Datapixx('RegWrRd');
micStatus = Datapixx('GetMicrophoneStatus');
[audioData, underflow, overflow] = Datapixx('ReadMicrophoneBuffer', micStatus.newBufferFrames, -1);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `numFrames` | 읽어올 오디오 프레임 수(스트리밍 시 `newBufferFrames` 이하) | 필수 |
| `bufferAddress` | Datapixx RAM 바이트 주소(`-1`이면 순환 버퍼 연속 스트리밍) | 마지막 `SetMicrophoneSchedule`의 `bufferBaseAddress` |
| `bufferData` *(반환)* | `-1`~`+1` 범위의 오디오 행렬(스테레오: 1행=왼쪽, 2행=오른쪽; 모노: 1행) | — |
| `underflow` / `overflow` *(반환)* | 스트리밍 읽기 과속(`underflow=1`) 또는 지연으로 데이터 유실(`overflow=1`) 플래그 | — |

## 주의할 점

- 반환 채널 수는 마지막 `SetMicrophoneSchedule` 호출의 `lrMode` 설정과 같다고 가정합니다.
- 스트리밍(`bufferAddress = -1`) 시 `numFrames`가 `GetMicrophoneStatus`의 `newBufferFrames`를 넘으면 언더플로가, `newBufferFrames`가 `numBufferFrames`를 넘으면 오버플로가 발생하며 `numStreamUnderflows`·`numStreamOverflows`가 증가합니다.
- `numFrames`를 기존 `bufferData` 크기에 맞추면 동적 메모리 할당 오버헤드를 줄일 수 있습니다(예제: `DatapixxMicrophone*Demo`).

---
<sub>출처: [psychtoolbox.org/docs/Datapixx-ReadMicrophoneBuffer](https://psychtoolbox.org/docs/Datapixx-ReadMicrophoneBuffer) · 확인: 2026-12-23 · 관련: [Datapixx](Datapixx.md), [Datapixx('SetMicrophoneSchedule')](Datapixx-SetMicrophoneSchedule.md), [Datapixx('StartMicrophoneSchedule')](Datapixx-StartMicrophoneSchedule.md), [Datapixx('StopMicrophoneSchedule')](Datapixx-StopMicrophoneSchedule.md), [Datapixx('GetMicrophoneStatus')](Datapixx-GetMicrophoneStatus.md)</sub>
