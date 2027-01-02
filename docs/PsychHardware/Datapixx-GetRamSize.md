# Datapixx('GetRamSize') — 내부 RAM 용량 조회

> 📘 원문 번역본: [Datapixx('GetRamSize') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Datapixx-GetRamSize.md)

연결된 Datapixx 장치의 내부 RAM 용량을 바이트 단위로 반환하는 하위 명령입니다.

## 자주 쓰는 예시

```matlab
Datapixx('Open');
ramBytes = Datapixx('GetRamSize');        % 내부 RAM 용량(바이트)
ramMB = ramBytes / (1024 * 1024);         % MB 단위 변환
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `ramSize` *(반환)* | Datapixx 내부 RAM 전체 크기(바이트) | — |

## 주의할 점

- ADC·DAC·오디오·DIN·TOUCHPixx 스케줄의 `bufferBaseAddress`와 버퍼 크기를 직접 배치할 때 전체 메모리 한도를 확인하는 데 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/Datapixx-GetRamSize](https://psychtoolbox.org/docs/Datapixx-GetRamSize) · 확인: 2026-12-23 · 관련: [Datapixx](Datapixx.md), [Datapixx('Open')](Datapixx-Open.md), [Datapixx('GetFirmwareRev')](Datapixx-GetFirmwareRev.md)</sub>
