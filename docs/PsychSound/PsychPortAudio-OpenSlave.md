# PsychPortAudio('OpenSlave') — 가상 슬레이브 오디오 장치 열기

> 📘 원문 번역본: [PsychPortAudio('OpenSlave') — 원문 충실 번역](../../docs-full-ko/PsychSound/PsychPortAudio-OpenSlave.md)

마스터 오디오 장치 `pamaster`에 연결된 가상 슬레이브 장치를 열어 핸들 `pahandle`을 반환합니다. 하나의 물리 사운드카드에서 여러 독립 사운드트랙을 믹싱하거나 채널 부분집합을 독립 제어할 때 사용합니다.

## 자주 쓰는 예시

```matlab
pamaster = PsychPortAudio('Open', [], 1 + 8, 1, 48000, 2);             % mode +8로 마스터 장치 열기
slave1 = PsychPortAudio('OpenSlave', pamaster, 1);                     % 마스터 전체 채널을 쓰는 재생 슬레이브
slave2 = PsychPortAudio('OpenSlave', pamaster, 3, [2, 2], [1, 6; 12, 14]); % 16ch 마스터의 재생·캡처 채널 매핑
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `pamaster` | 마스터 오디오 장치 핸들 (`Open`에서 `mode` 플래그 `+8`로 생성; AM 변조기는 다른 재생 슬레이브 핸들도 가능) | 필수 |
| `mode` | 동작 모드 (`Open` 마스터 모드의 부분집합, `+8` 불가; 슬레이브 전용 플래그: `32` AM 변조기, `64` 출력 캡처, `256` AM 변조기 정지 시 무음; 모니터링 예외 허용) | 마스터 기본 모드 |
| `channels` | 사용할 재생·캡처 채널 수 | 마스터의 모든 채널 |
| `selectchannels` | 슬레이브 논리 채널을 마스터 채널(1부터 시작)에 대응시키는 행렬 (단방향: `1 × channels`, 전이중: `2 × max(channels)` — 1행 재생, 2행 캡처) | 마스터 기본 채널 순서 |

## 주의할 점

- 모든 슬레이브는 마스터와 같은 물리 하드웨어에서 동작하므로 지연 모드·타이밍·샘플링 주파수를 공유하며, 버퍼·스케줄·시작·종료 시각은 슬레이브마다 독립적으로 제어할 수 있습니다.
- `mode = 32`(`kPortAudioIsAMModulator`)는 소리 대신 진폭 변조(AM) 엔벨로프를 공급하며, `256`(`kPortAudioAMModulatorNeutralIsZero`)을 합산하면 변조기 정지 시 무음을 출력합니다(슬레이브 출력 장치에 붙은 변조기에서만 동작).
- `mode = 64`(`kPortAudioIsOutputCapture`)를 지정하면 마스터 장치의 출력 채널로 나가는 오디오 스트림 자체를 캡처해 디버깅이나 문서화에 활용할 수 있습니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychPortAudio-OpenSlave](https://psychtoolbox.org/docs/PsychPortAudio-OpenSlave) · 확인: 2026-12-23 · 관련: [Open](PsychPortAudio-Open.md), [Close](PsychPortAudio-Close.md), [Volume](PsychPortAudio-Volume.md), [GetDeviceSettings](PsychPortAudio-GetDeviceSettings.md)</sub>
