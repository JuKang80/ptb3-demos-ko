# Datapixx('GetAudioStatus') — 오디오 재생 상태 조회

> 📘 원문 번역본: [Datapixx('GetAudioStatus') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Datapixx-GetAudioStatus.md)

오디오 파형 재생 스케줄, 좌·우 채널 볼륨, 버퍼 프레임 위치 및 스트리밍 오류 횟수를 담은 구조체를 반환하는 하위 명령입니다.

## 자주 쓰는 예시

```matlab
Datapixx('RegWrRd');
audioStatus = Datapixx('GetAudioStatus');
freeFrames = audioStatus.freeBufferFrames;  % 스트리밍 쓰기 가능한 프레임 수
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `status` *(반환)* | 오디오 재생·볼륨·버퍼 상태 구조체 | — |
| `status.scheduleRunning` / `scheduleOnset` / `scheduleRate` / `lrMode` | 재생 실행 중 여부(`1`/`0`), 시작 지연(초), 샘플레이트(샘플/초), 좌·우 채널 업데이트 모드 | — |
| `status.volumeAudioOutLeft` / `volumeAudioOutRight` | `Audio Out` 잭 왼쪽·오른쪽 채널 볼륨 | — |
| `status.volumeSpeakerLeft` / `volumeSpeakerRight` | 내부 스피커 왼쪽·오른쪽 채널 볼륨 | — |
| `status.bufferBaseAddress` / `bufferSize` / `numBufferFrames` | 파형 버퍼 시작 주소, 크기(바이트), 전체 오디오 샘플 수 | — |
| `status.currentWriteFrame` / `currentReadFrame` / `freeBufferFrames` / `maxScheduleFrames` | 다음 쓰기 프레임, 현재 재생 프레임, 추가 쓰기 가능 프레임 수, 자동 정지 프레임(`0`=무제한) | — |
| `status.numStreamUnderflows` / `numStreamOverflows` | `SetAudioSchedule` 이후 `WriteAudioBuffer` 스트리밍 언더플로·오버플로 누적 횟수 | — |

## 주의할 점

- 최신 재생 위치와 `freeBufferFrames`를 읽으려면 직전에 `RegWrRd`를 호출해 로컬 레지스터 캐시를 갱신합니다.
- 스트리밍 재생 시 다음 `WriteAudioBuffer` 호출은 `audioStatus.freeBufferFrames` 이하로 써야 오버플로를 방지합니다(예제: `DatapixxSimonGame`, `DatapixxAudio*Demo`).

---
<sub>출처: [psychtoolbox.org/docs/Datapixx-GetAudioStatus](https://psychtoolbox.org/docs/Datapixx-GetAudioStatus) · 확인: 2026-12-23 · 관련: [Datapixx](Datapixx.md), [Datapixx('InitAudio')](Datapixx-InitAudio.md), [Datapixx('SetAudioSchedule')](Datapixx-SetAudioSchedule.md), [Datapixx('StartAudioSchedule')](Datapixx-StartAudioSchedule.md), [Datapixx('StopAudioSchedule')](Datapixx-StopAudioSchedule.md), [Datapixx('WriteAudioBuffer')](Datapixx-WriteAudioBuffer.md)</sub>
