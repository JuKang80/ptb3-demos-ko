# PsychPortAudio('GetAudioData') — 캡처한 오디오 데이터 가져오기

> 📘 원문 번역본: [PsychPortAudio('GetAudioData') — 원문 충실 번역](../../docs-full-ko/PsychSound/PsychPortAudio-GetAudioData.md)

오디오 장치 `pahandle`에서 녹음 중인 오디오 데이터를 가져오거나, 캡처 시작 전에 내부 녹음 버퍼를 미리 할당합니다. 오디오 행렬과 절대 샘플 위치, 오버플로 여부, 캡처 시작 시각 추정치를 반환합니다.

## 자주 쓰는 예시

```matlab
PsychPortAudio('GetAudioData', pahandle, 10);                                             % 캡처 시작 전 10초 분량 내부 버퍼 할당
[audioData, absPos, overflow, captureStart] = PsychPortAudio('GetAudioData', pahandle);   % 누적된 녹음 데이터 가져오기
[fixedChunk, absPos, overflow] = PsychPortAudio('GetAudioData', pahandle, [], 0.5, 0.5, 1); % 0.5초 고정 크기 single 청크 수신
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `pahandle` | 캡처 데이터를 가져올 오디오 장치 핸들 | 필수 |
| `amountToAllocateSecs` | 캡처 시작 전 할당할 내부 녹음 버퍼 크기(초) | 기존 할당 버퍼 사용 |
| `minimumAmountToReturnSecs` | 반환 전까지 모을 최소 녹음 길이(초, 미달 시 대기) | 있는 만큼 즉시 반환 (없으면 빈 행렬) |
| `maximumAmountToReturnSecs` | 한 번의 호출에서 반환할 최대 녹음 길이(초) | 버퍼에 쌓인 데이터 전부 반환 |
| `singleType` | 반환 행렬 정밀도 (`0`: `double`, `1`: `single` — 메모리 절반, 24비트 ADC까지 손실 없음) | `0` (`double`) |

반환값 `[audiodata, absrecposition, overflow, cstarttime]`에서 `audiodata`는 `-1.0`~`+1.0` 범위의 행(채널)×열(샘플) 행렬입니다. `absrecposition`은 현재 세션 시작(`Start`) 이후 첫 열의 절대 샘플 위치이며, `overflow`는 버퍼 초과로 데이터가 유실되었는지(`1`), `cstarttime`은 첫 샘플의 하드웨어 캡처 시각 추정치(초)를 뜻합니다.

## 주의할 점

- 캡처를 시작하기 전에 `amountToAllocateSecs`로 내부 버퍼를 반드시 할당해야 하며, 녹음 중에는 `amountToAllocateSecs`보다 짧은 주기로 호출해 `overflow = 1`(데이터 유실)을 막아야 합니다(예: 1초마다 호출 시 최소 2초 버퍼 할당).
- `minimumAmountToReturnSecs`와 `maximumAmountToReturnSecs`에 같은 값(할당 버퍼보다 훨씬 작은 값)을 주면 항상 고정 크기 행렬을 받아 후처리와 메모리 단편화 방지에 유리합니다.
- `cstarttime`은 전체 녹음 설정을 미리 정밀 보정한 환경에서만 밀리초 수준 정확도로 신뢰할 수 있습니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychPortAudio-GetAudioData](https://psychtoolbox.org/docs/PsychPortAudio-GetAudioData) · 확인: 2026-12-22 · 관련: [Open](PsychPortAudio-Open.md), [Start](PsychPortAudio-Start.md), [Stop](PsychPortAudio-Stop.md), [GetDeviceSettings](PsychPortAudio-GetDeviceSettings.md)</sub>
