# Datapixx('GetDinStatus') — 디지털 입력 상태 조회

> 📘 원문 번역본: [Datapixx('GetDinStatus') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Datapixx-GetDinStatus.md)

디지털 입력(DIN)의 루프백·입출력 방향·디바운스 설정과 전이 로그 버퍼 상태를 담은 구조체를 반환하는 하위 명령입니다.

## 자주 쓰는 예시

```matlab
Datapixx('RegWrRd');
dinStatus = Datapixx('GetDinStatus');
newEvents = dinStatus.newLogFrames;  % 아직 읽지 않은 전이 로그 프레임 수
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `status` *(반환)* | 디지털 입력 설정 및 로그 버퍼 상태 구조체 | — |
| `status.doutDinLoopback` / `dataDirection` / `dataOutStrength` / `debounce` | DOUT→DIN 루프백(`1`/`0`), 24비트 출력 방향 마스크, 출력 구동 강도, 30ms 디바운스 여부(`1`/`0`) | — |
| `status.logRunning` / `bufferBaseAddress` / `bufferSize` / `numBufferFrames` | 전이 로깅 실행 중 여부(`1`/`0`), 로그 버퍼 시작 주소, 크기(바이트), 전체 프레임 수 | — |
| `status.currentWriteFrame` / `currentReadFrame` / `newLogFrames` / `numLogUnderflows` | 다음 쓰기 프레임, 다음 읽기 프레임, 읽기 가능 프레임 수(`write - read`), `ReadDinLog` 언더플로 누적 횟수 | — |

## 주의할 점

- 최신 로그 프레임 수(`newLogFrames`)를 확인하려면 호출 직전에 `RegWrRd`를 실행해야 합니다.
- `ReadDinLog`에 요청하는 프레임 수가 `dinStatus.newLogFrames`를 초과하면 언더플로가 발생합니다(예제: `DatapixxSimonGame`, `DatapixxDin*Demo`).

---
<sub>출처: [psychtoolbox.org/docs/Datapixx-GetDinStatus](https://psychtoolbox.org/docs/Datapixx-GetDinStatus) · 확인: 2026-12-23 · 관련: [Datapixx](Datapixx.md), [Datapixx('SetDinLog')](Datapixx-SetDinLog.md), [Datapixx('StartDinLog')](Datapixx-StartDinLog.md), [Datapixx('StopDinLog')](Datapixx-StopDinLog.md), [Datapixx('ReadDinLog')](Datapixx-ReadDinLog.md)</sub>
