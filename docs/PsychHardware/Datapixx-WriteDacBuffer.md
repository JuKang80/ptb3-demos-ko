# Datapixx('WriteDacBuffer') — DAC 파형 버퍼 다운로드

> 📘 원문 번역본: [Datapixx('WriteDacBuffer') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Datapixx-WriteDacBuffer.md)

호스트 PC에서 Datapixx 내부 RAM 파형 버퍼로 DAC 아날로그 출력 전압 데이터를 전송합니다.

## 자주 쓰는 예시

```matlab
dacWave = sin(linspace(0, 2*pi, 1000));   % 1채널 DAC 파형(행=채널, 열=샘플)
[nextAddress, underflow, overflow] = Datapixx('WriteDacBuffer', dacWave, 0, [0]);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `bufferData` | DAC 파형 전압 2D 행렬(각 행=DAC 채널, 각 열=동시 샘플) | 필수 |
| `bufferAddress` | Datapixx RAM 시작 바이트 주소(`-1`이면 원형 버퍼 끝에 연속 스트리밍) | `0` |
| `channelList` | 전압→이진 DAC 변환 시 전압 범위 참조용 채널 목록 | `[0:numChannels-1]` |
| `nextBufferAddress` *(반환)* | 다운로드 완료 후 이어지는 다음 RAM 바이트 주소(연속 파형 적재에 활용) | — |
| `underflow`, `overflow` *(반환)* | 스트리밍 데이터 공급 부족/초과 시 `1`로 설정되는 오류 플래그 | — |

## 주의할 점

- Datapixx 내부 RAM(보통 128MB, `Datapixx('GetRamSize')`로 조회)은 모든 입출력 하위 시스템이 공유합니다.
- `-1` 스트리밍 모드를 쓰려면 먼저 `SetDacSchedule`과 `bufferAddress ~= -1`인 `WriteDacBuffer` 호출로 버퍼를 초기화해야 합니다.
- 스트리밍 시 `GetDacStatus`의 `freeBufferFrames`를 초과해 쓰거나 공급이 지연되면 글리치가 발생하며 `numStreamUnderflows`/`numStreamOverflows`가 증가합니다. 예제는 `DatapixxDac*Demo`를 참고합니다.

---
<sub>출처: [psychtoolbox.org/docs/Datapixx-WriteDacBuffer](https://psychtoolbox.org/docs/Datapixx-WriteDacBuffer) · 확인: 2026-12-23 · 관련: [Datapixx](Datapixx.md), [Datapixx('SetDacSchedule')](Datapixx-SetDacSchedule.md), [Datapixx('GetDacStatus')](Datapixx-GetDacStatus.md), [Datapixx('GetRamSize')](Datapixx-GetRamSize.md)</sub>
