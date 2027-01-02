# DaqAOutScan — 클록 기반 아날로그 출력 파형 연속 송출

> 📘 원문 번역본: [DaqAOutScan — 원문 충실 번역](../../docs-full-ko/PsychHardware/DaqAOutScan.md)

USB-1208FS의 아날로그 출력 채널 1~2개에 샘플링된 전압 파형 행렬을 지정한 속도로 연속 출력하는 함수입니다.

## 자주 쓰는 예시

```matlab
t = (0:999)' / 1000;
wave = 0.5 * (1 + sin(2 * pi * 5 * t));   % 0~1 범위의 5 Hz 사인파
outOpts.FirstChannel = 0;  outOpts.LastChannel = 0;  outOpts.f = 1000;
outParams = DaqAOutScan(daqDevice, wave, outOpts);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `DeviceIndex` | `PsychHID('Devices')` 기준 USB-1208FS 장치(인터페이스 0) 인덱스 | 필수 |
| `v` | 채널당 한 열인 출력 행렬(`0`~`1` double → `0`~`4.095 V`; 1채널은 행·열 벡터 모두 가능) | 필수 |
| `options.FirstChannel` / `LastChannel` | 출력 시작·끝 채널 번호(`0` 또는 `1`, `FirstChannel <= LastChannel`) | 필수 |
| `options.f` | 채널당 출력 샘플링 주파수(Hz; `0.596/c`~`10e6/c`) | 필수 |
| `options.trigger` / `getReports` / `print` | 외부 트리거 대기(`1`), 블록 전송 전 리포트 대기(`1`), 진단 출력(`1`) | `0` / `1` / `0` |

## 주의할 점

- USB-1608FS에는 아날로그 출력 포트가 없어 지원하지 않습니다.
- 실측 안정 한계는 1채널 최대 `2000 sample/s`, 2채널 최대 `200 sample/channel/s` 수준이며, 이보다 빠르면 데이터 언더런이나 `PsychHID SetReport` 응답 정지가 발생할 수 있습니다.
- 반환 구조체 `params`에는 실제 주파수(`fActual`), 출력 샘플 수(`countActual`), 첫·마지막 리포트 전송 시각(`start`, `end`)이 담깁니다.

---
<sub>출처: [psychtoolbox.org/docs/DaqAOutScan](https://psychtoolbox.org/docs/DaqAOutScan) · 확인: 2026-12-23 · 관련: [DaqAOut](DaqAOut.md), [DaqAOutStop](DaqAOutStop.md), [DaqAInScan](DaqAInScan.md), [Daq](Daq.md), [DaqTest](../PsychTests/DaqTest.md)</sub>
