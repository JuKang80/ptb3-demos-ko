# Datapixx('WriteDoutBuffer') — 디지털 출력 파형 버퍼 쓰기

> 📘 원문 번역본: [Datapixx('WriteDoutBuffer') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Datapixx-WriteDoutBuffer.md)

호스트 PC에서 Datapixx 내부 RAM 디지털 파형 버퍼로 트리거 시퀀스 및 임의 디지털 출력 파형을 전송합니다.

## 자주 쓰는 예시

```matlab
doutWave = [1 0 3 0 1 0];   % 각 원소가 DOUT 비트 0~15 상태
[nextAddress, underflow, overflow] = Datapixx('WriteDoutBuffer', doutWave, 8e6);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `bufferData` | 각 원소가 DOUT 비트 `0`~`15`의 새 값을 담는 1차원 벡터 | 필수 |
| `bufferAddress` | Datapixx RAM 시작 바이트 주소(`-1`이면 원형 버퍼 끝에 연속 스트리밍) | `8e6` |
| `nextBufferAddress` *(반환)* | 다운로드 완료 후 이어지는 다음 RAM 바이트 주소(연속 파형 적재에 활용) | — |
| `underflow`, `overflow` *(반환)* | 스트리밍 데이터 공급 부족/초과 시 `1`로 설정되는 오류 플래그 | — |

## 주의할 점

- Datapixx 내부 RAM(보통 128MB, `Datapixx('GetRamSize')`로 조회)은 모든 입출력 하위 시스템이 공유합니다.
- `-1` 스트리밍 모드는 먼저 `SetDoutSchedule`과 `bufferAddress ~= -1`인 `WriteDoutBuffer` 호출로 버퍼를 초기화한 뒤 사용합니다.
- 스트리밍 시 `GetDoutStatus`의 `freeBufferFrames`를 초과하거나 공급이 늦으면 글리치가 발생하며 `numStreamUnderflows`/`numStreamOverflows`가 증가합니다. 예제는 `DatapixxDout*Demo`를 참고합니다.

---
<sub>출처: [psychtoolbox.org/docs/Datapixx-WriteDoutBuffer](https://psychtoolbox.org/docs/Datapixx-WriteDoutBuffer) · 확인: 2026-12-23 · 관련: [Datapixx](Datapixx.md), [Datapixx('SetDoutSchedule')](Datapixx-SetDoutSchedule.md), [Datapixx('GetDoutStatus')](Datapixx-GetDoutStatus.md), [Datapixx('GetRamSize')](Datapixx-GetRamSize.md)</sub>
