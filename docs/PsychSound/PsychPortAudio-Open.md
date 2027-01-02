# PsychPortAudio('Open') — 사운드 드라이버 초기화와 오디오 장치 열기

> 📘 원문 번역본: [PsychPortAudio('Open') — 원문 충실 번역](../../docs-full-ko/PsychSound/PsychPortAudio-Open.md)

`InitializePsychSound`로 `PsychPortAudio` 드라이버를 불러온 뒤, `PsychPortAudio('Open')`으로 오디오 장치를 열어 핸들 `pahandle`을 반환합니다.

## 자주 쓰는 예시

```matlab
InitializePsychSound(1);                               % 저지연 모드로 드라이버 초기화
pahandle = PsychPortAudio('Open', [], 1, 1, 48000, 2); % 기본 장치, 재생 전용, 48kHz 스테레오
recHandle = PsychPortAudio('Open', [], 2, 1, [], 1);   % 기본 장치, 캡처 전용, 모노
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `reallyneedlowlatency` | `InitializePsychSound` 전용: `1`이면 저지연을 강하게 요청 | `0` |
| `deviceid` | 열 오디오 장치 인덱스 (`GetDevices`로 조회) | 시스템 기본 장치 |
| `mode` | 동작 모드 (`1`: 재생, `2`: 캡처, `3`: 동시 캡처·재생, `+8`: 마스터 장치) | `1` (재생 전용) |
| `reqlatencyclass` | 지연·독점 수준 (`0`: 지연 무시, `1`: 공존+저지연, `2`: 장치 독점, `3`: 최공격적 설정, `4`: 조건 미달 시 실패) | `1` |
| `freq` | 샘플링 주파수(Hz) | 장치 기본값 |
| `channels` | 채널 수 (동시 캡처·재생 시 `[출력 채널 수, 입력 채널 수]` 벡터 가능) | `2` (스테레오) |
| `buffersize`, `suggestedLatency` | 버퍼 크기와 권장 지연 (작을수록 지연은 줄지만 끊김 위험 증가; 자동 조정 실패 시에만 지정) | 자동 결정 |
| `selectchannels` | 다채널 카드에서 사용할 물리 채널 선택 행렬 | 기본 채널 순서 |

## 주의할 점

- `InitializePsychSound`는 실험 스크립트 맨 앞에서 호출합니다. 같은 세션의 중복 호출은 무시되므로 설정을 바꾸려면 `clear all`로 초기화해야 합니다.
- 대부분의 운영체제에서 물리 장치 하나는 세션당 한 번만 열 수 있습니다. 같은 장치를 여러 번 쓰려면 마스터 장치(`mode`에 `+8`)와 `OpenSlave`를 사용하며, 동시 캡처·재생(`mode = 3`)은 하드웨어에 따라 불안정할 수 있습니다.
- Windows에서는 MME(지연·오차 최대 500ms) 대신 WDM/KS나 WASAPI(Windows 10 약 10ms, Windows 7 약 20ms, 밀리초 수준 정밀도)를 써야 연구용 자극에 적합하며, macOS·Linux는 기본으로 저지연·고정밀 동작을 지원합니다. `selectchannels`는 macOS와 Windows WASAPI 일부 구성에서만 지원되고 미지원 환경에서는 조용히 무시됩니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychPortAudio-Open](https://psychtoolbox.org/docs/PsychPortAudio-Open), [InitializePsychSound](https://psychtoolbox.org/docs/InitializePsychSound) · 확인: 2026-12-22 · 관련: [OpenSlave](PsychPortAudio-OpenSlave.md), [Close](PsychPortAudio-Close.md), [GetDevices](PsychPortAudio-GetDevices.md), [FillBuffer](PsychPortAudio-FillBuffer.md)</sub>
