# Datapixx('SetDinLog') — 디지털 입력 전이 로깅 설정

> 📘 원문 번역본: [Datapixx('SetDinLog') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Datapixx-SetDinLog.md)

디지털 입력의 상승·하강 에지를 마이크로초 정밀도 시간 태그와 함께 기록할 로그 버퍼를 초기화합니다.

## 자주 쓰는 예시

```matlab
Datapixx('SetDinLog', 12e6, 1000);   % RAM 버퍼 초기화(이전 로그 삭제)
Datapixx('StartDinLog');             % 전이 로깅 시작
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `bufferBaseAddress` | 기록된 전이 데이터를 담을 Datapixx 내부 RAM 버퍼 시작 주소 | `12e6` |
| `numBufferFrames` | Datapixx 내부 RAM 로그 버퍼 크기 | `1000` |

## 주의할 점

- 버튼 박스 반응 모니터링이나 병렬 포트 데이터 읽기에 적합하며, 첫 `StartDinLog` 호출 전에 반드시 `SetDinLog`로 로그를 초기화해야 합니다.
- 버퍼는 순환 구조이므로 연속 `ReadDinLog` 호출 사이의 전이를 모두 담을 수 있게 `numBufferFrames`를 충분히 잡아야 합니다(`GetDinStatus`의 `newLogFrames`로 미수신 전이 수 확인).
- `SetDinLog`를 한 번 호출한 뒤에는 `StartDinLog`/`StopDinLog`를 여러 번 호출해 로깅을 켜고 끌 수 있습니다. 예시는 `DatapixxSimonGame`, `DatapixxDin*Demo`를 참고합니다.

---
<sub>출처: [psychtoolbox.org/docs/Datapixx-SetDinLog](https://psychtoolbox.org/docs/Datapixx-SetDinLog) · 확인: 2026-12-23 · 관련: [Datapixx](Datapixx.md), [Datapixx('EnableDinDebounce')](Datapixx-EnableDinDebounce.md), [Datapixx('StartDinLog')](Datapixx-StartDinLog.md), [Datapixx('StopDinLog')](Datapixx-StopDinLog.md), [Datapixx('GetDinStatus')](Datapixx-GetDinStatus.md), [Datapixx('ReadDinLog')](Datapixx-ReadDinLog.md)</sub>
