# PsychTweak — PTB 저수준 동작·디버깅 파라미터 조정

> 📘 원문 번역본: [PsychTweak — 원문 충실 번역](../../docs-full-ko/PsychBasic/PsychTweak.md)

모든 Psychtoolbox MEX 파일에 영향을 주는 저수준 동작 옵션(가상 머신 호환, 멀티 GPU 선택, GStreamer·LibUSB 디버깅, Linux 시계 선택, Windows 시계 우회 등)을 설정합니다.

## 자주 쓰는 예시

```matlab
clear mex;                                      % MEX 로드 전 초기화 권장
PsychTweak('ScreenVerbosity', 3);               % Screen 초기 로그 출력 상세도 설정
PsychTweak('UseGPUIndex', 0);                   % 멀티 GPU 환경에서 GPU 0 선택
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `subcommand` | 조정 항목 (`'Reset'`, `'PrepareForVirtualMachine'`, `'ScreenVerbosity'`, `'UseGPUIndex'`, `'GStreamerDebug'`, `'GStreamerDumpFilterGraph'`, `'GStreamerPlaybackThreadingMethod'`, `'LibUSBDebug'`, Linux 전용 `'GetSecsClock'`, Windows 전용 `'DontDisableProcessorIdling'`·`'BackwardTimejumpTolerance'`·`'ForwardTimejumpTolerance'`·`'ExecuteOnCPUCores'`·`'ClockWorkarounds'`) | 필수 |
| `value(s)` | 항목별 설정값 (`ScreenVerbosity` 기본 `3`, `UseGPUIndex` 기본 `0`, `GStreamerPlaybackThreadingMethod` 기본 `3`, `LibUSBDebug` 기본 `0`, Linux `GetSecsClock` 기본 `0`, Windows `BackwardTimejumpTolerance` 기본 `1e-7`초·`ForwardTimejumpTolerance` 기본 `0.25`초 등) | 항목별 기본값 적용 |

## 주의할 점

- **MEX 로드 전 호출 필수**: 다른 Psychtoolbox MEX 파일을 호출하기 전에 실행해야 하며, 확실하지 않으면 먼저 `clear mex`를 호출합니다. 이미 로드된 MEX가 있으면 설정이 일관되지 않아 오동작할 수 있습니다.
- **OS별 시계 설정 주의**: Linux `GetSecsClock`에서 정밀도가 검증된 값은 `0`(`CLOCK_REALTIME`)과 `1`(`CLOCK_MONOTONIC`)뿐입니다. Windows `ClockWorkarounds`의 `lowres`·`defaultlowres`는 `+/- 1ms` 저해상도 백업 타이머로 전환해 `PsychPortAudio`·비디오 캡처·하드웨어 I/O 실패를 유발하므로 실사용을 피합니다.
- `'PrepareForVirtualMachine'`은 가상 머신 환경의 기초 테스트·개발·간단한 데모 실행용이며 실제 타이밍 민감 실험에는 적합하지 않습니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychTweak](https://psychtoolbox.org/docs/PsychTweak) · 확인: 2026-12-25 · 관련: [Preference](../Screen/Preference.md), [GetSecs](GetSecs.md), [WaitSecs](WaitSecs.md), [PsychPortAudio](../PsychSound/PsychPortAudio.md), [PsychHID](../PsychHardware/PsychHID.md)</sub>
