# Datapixx('GetMicrophoneStatus') — 오디오 입력 상태 조회

> 📘 원문 번역본: [Datapixx('GetMicrophoneStatus') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Datapixx-GetMicrophoneStatus.md)

마이크·라인 입력 소스, 게인, 루프백 여부와 오디오 획득 스케줄 및 버퍼 상태를 담은 구조체를 반환하는 하위 명령입니다.

## 자주 쓰는 예시

```matlab
Datapixx('RegWrRd');
micStatus = Datapixx('GetMicrophoneStatus');
readyFrames = micStatus.newBufferFrames;  % 새로 읽을 수 있는 오디오 프레임 수
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `status` *(반환)* | 오디오 입력 설정 및 수집 버퍼 상태 구조체 | — |
| `status.source` / `gain` / `audioLoopback` | 입력 소스(`0`=미설정, `1`=`MIC IN`, `2`=`Audio IN`), 입력 증폭 게인, 내부 오디오 루프백 여부(`1`/`0`) | — |
| `status.scheduleRunning` / `scheduleOnset` / `scheduleRate` / `lrMode` | 획득 실행 중 여부(`1`/`0`), 시작 지연(초), 샘플링 속도(샘플/초), 좌·우 획득 모드 | — |
| `status.bufferBaseAddress` / `bufferSize` / `numBufferFrames` | 획득 버퍼 시작 주소, 크기(바이트), 전체 샘플 수 | — |
| `status.currentWriteFrame` / `currentReadFrame` / `newBufferFrames` / `maxScheduleFrames` | 다음 쓰기 프레임, 다음 읽기 프레임, 읽을 수 있는 프레임 수(`write - read`), 자동 정지 프레임(`0`=무제한) | — |
| `status.numStreamUnderflows` / `numStreamOverflows` | `SetMicrophoneSchedule` 이후 `ReadMicrophoneBuffer` 스트리밍 언더플로·오버플로 누적 횟수 | — |

## 주의할 점

- 최신 수집 상태와 `newBufferFrames`를 얻으려면 호출 직전에 `RegWrRd`를 실행합니다.
- 스트리밍 녹음 시 `ReadMicrophoneBuffer`에 요청하는 프레임 수는 `micStatus.newBufferFrames`를 넘지 않아야 합니다(예제: `DatapixxMicrophone*Demo`, `DatapixxAudioFeedbackDemo`).

---
<sub>출처: [psychtoolbox.org/docs/Datapixx-GetMicrophoneStatus](https://psychtoolbox.org/docs/Datapixx-GetMicrophoneStatus) · 확인: 2026-12-23 · 관련: [Datapixx](Datapixx.md), [Datapixx('InitAudio')](Datapixx-InitAudio.md), [Datapixx('SetMicrophoneSchedule')](Datapixx-SetMicrophoneSchedule.md), [Datapixx('StartMicrophoneSchedule')](Datapixx-StartMicrophoneSchedule.md), [Datapixx('StopMicrophoneSchedule')](Datapixx-StopMicrophoneSchedule.md), [Datapixx('ReadMicrophoneBuffer')](Datapixx-ReadMicrophoneBuffer.md)</sub>
