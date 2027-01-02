# Datapixx('WriteAudioBuffer') — 오디오 파형 버퍼 다운로드

> 📘 원문 번역본: [Datapixx('WriteAudioBuffer') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Datapixx-WriteAudioBuffer.md)

호스트 PC에서 Datapixx 내부 RAM 파형 버퍼로 모노·스테레오 오디오 데이터를 전송합니다.

## 자주 쓰는 예시

```matlab
waveData = [leftWave; rightWave];   % -1~+1 범위 2행 스테레오 행렬
[nextAddress, underflow, overflow] = Datapixx('WriteAudioBuffer', waveData, 16e6);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `bufferData` | `-1`~`+1` 범위의 오디오 파형 2D 행렬(1행=모노, 2행=1행 왼쪽·2행 오른쪽 귀) | 필수 |
| `bufferAddress` | Datapixx RAM 시작 바이트 주소(`-1`이면 기존 원형 버퍼 끝에 연속 스트리밍) | `16e6` |
| `nextBufferAddress` *(반환)* | 다운로드 완료 후 이어지는 다음 RAM 바이트 주소(연속 파형 적재에 활용) | — |
| `underflow`, `overflow` *(반환)* | 스트리밍 데이터 공급 부족/초과 시 `1`로 설정되는 오류 플래그 | — |

## 주의할 점

- Datapixx 내부 RAM(보통 128MB, `Datapixx('GetRamSize')`로 조회)은 DAC·ADC·AUDIO 등 모든 I/O 하위 시스템이 공유합니다.
- `-1` 스트리밍 모드를 쓰려면 먼저 `SetAudioSchedule`과 `bufferAddress ~= -1`인 `WriteAudioBuffer` 호출로 버퍼를 초기화해야 합니다.
- 스트리밍 시 `GetAudioStatus`의 `freeBufferFrames`보다 많이 쓰면 오버플로, 공급이 늦으면 언더플로가 발생해 파형 글리치가 생기며 `numStreamUnderflows`/`numStreamOverflows`가 증가합니다. 예제는 `DatapixxSimonGame`, `DatapixxAudio*Demo`를 참고합니다.

---
<sub>출처: [psychtoolbox.org/docs/Datapixx-WriteAudioBuffer](https://psychtoolbox.org/docs/Datapixx-WriteAudioBuffer) · 확인: 2026-12-23 · 관련: [Datapixx](Datapixx.md), [Datapixx('InitAudio')](Datapixx-InitAudio.md), [Datapixx('SetAudioSchedule')](Datapixx-SetAudioSchedule.md), [Datapixx('GetAudioStatus')](Datapixx-GetAudioStatus.md), [Datapixx('GetRamSize')](Datapixx-GetRamSize.md)</sub>
