# DaqAInScan — 클록 기반 아날로그 입력 연속 스캔

> 📘 원문 번역본: [DaqAInScan — 원문 충실 번역](../../docs-full-ko/PsychHardware/DaqAInScan.md)

지정한 샘플링 주파수와 게인으로 여러 아날로그 입력 채널을 클록 동기 방식으로 연속 샘플링해 전압 행렬로 반환하는 함수입니다.

## 자주 쓰는 예시

```matlab
scanOpts.channel = [8, 9];         % USB-1208FS 단일 종단 채널 0, 1
scanOpts.range = [0, 0];           % 채널별 게인 범위 코드(0~7)
scanOpts.f = 1000;                 % 채널당 1000 Hz
scanOpts.count = 1000;             % 채널당 1000샘플(1초)
[scanData, scanParams] = DaqAInScan(daqDevice, scanOpts);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `DeviceIndex` | `PsychHID('Devices')` 기준 Daq 장치(인터페이스 0) 인덱스 | 필수 |
| `options.channel` | USB-1208FS에서 스캔할 채널 목록 벡터(길이 1~8, 값 `0`~`15`) | `FirstChannel`/`LastChannel` 사용 |
| `options.range` | 채널별 게인 범위 코드(`0`~`7`) 벡터(1208FS 단일 종단은 ±10V 고정) | 1208FS 차동 시 `3` 가정 |
| `options.FirstChannel` / `LastChannel` | 연속 채널 스캔 시작·끝 번호(USB-1608FS에서는 필수 방식, `0`~`7`) | 1608FS: `0` / `FirstChannel` |
| `options.f` | 채널당 샘플링 주파수(Hz; `0.596/c`~`10e6/c`) | 필수 |
| `options.count` | 채널당 샘플 수(`1`~`4e9` 또는 무한 연속 모드 `Inf`) | 필수 |
| `options.immediate` / `trigger` / `retrigger` / `print` | 즉시 전송(`1`), 외부 트리거(`1`), 재트리거(`1`), 진단 출력(`1`) 플래그 | 모두 `0` |

## 주의할 점

- 한 번의 호출로 스캔이 끝날 때까지 실행이 차단되므로, 자극 제시와 병행하려면 `DaqAInScanBegin`·`DaqAInScanContinue`·`DaqAInScanEnd`로 나눠 호출합니다.
- USB-1208FS에서는 `options.channel`과 `options.range`를 함께 지정하는 것이 안전하며, 반면 USB-1608FS는 연속 채널(`FirstChannel`~`LastChannel`)만 지원하고 `options.channel`을 무시합니다.
- `options.immediate = 1`은 저속 측정에서 수신 지연을 줄이지만, 전체 샘플링 속도가 초당 2,000샘플을 넘을 때는 데이터 손실을 막기 위해 블록 모드(`0`)를 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/DaqAInScan](https://psychtoolbox.org/docs/DaqAInScan) · 확인: 2026-12-23 · 관련: [DaqAInScanBegin](DaqAInScanBegin.md), [DaqAInScanContinue](DaqAInScanContinue.md), [DaqAInScanEnd](DaqAInScanEnd.md), [DaqAInStop](DaqAInStop.md), [DaqALoadQueue](DaqALoadQueue.md), [DaqAIn](DaqAIn.md)</sub>
