# alBufferData — OpenAL 버퍼에 오디오 데이터 적재

> 📘 원문 번역본: [alBufferData — 원문 충실 번역](../../docs-full-ko/PsychSound/alBufferData.md)

OpenAL 오디오 버퍼(`bid`)에 PCM 오디오 파형 데이터를 채우는 MOAL 인터페이스 함수입니다. `alGenBuffers`로 만든 버퍼에 포맷, 바이트 크기, 샘플레이트를 지정해 사운드를 올립니다.

## 자주 쓰는 예시

```matlab
global AL;
bufferId = alGenBuffers(1);
audioData = int16(randn(1, 44100) * 32767); % 1초 분량 16비트 모노 노이즈
alBufferData(bufferId, AL.FORMAT_MONO16, audioData, length(audioData) * 2, 44100);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `bid` | 데이터를 채울 OpenAL 버퍼 ID (`alGenBuffers` 반환값) | 필수 |
| `format` | 오디오 포맷 상수 (예: `AL.FORMAT_MONO16`, `AL.FORMAT_STEREO16`, `AL.FORMAT_MONO8`) | 필수 |
| `data` | 적재할 PCM 오디오 샘플 배열 (일반적으로 `int16` 또는 `uint8`) | 필수 |
| `size` | `data`의 총 바이트 크기 (`int16`이면 샘플 수 × 2) | 필수 |
| `freq` | 오디오 샘플레이트(Hz, 예: `44100`) | 필수 |

## 주의할 점

- `size`는 샘플 개수가 아니라 바이트 단위 크기입니다. `int16` 배열은 `length(audioData) * 2`처럼 2를 곱해 전달합니다.
- 모든 OpenAL 구현에서 공통으로 지원하는 표준 포맷은 부호 있는 16비트 정수(`int16`)와 부호 없는 8비트 정수(`uint8`)입니다.
- 호출 전 `InitializeMatlabOpenAL`과 `global AL;` 선언이 필요하며, 파일 위치는 `Psychtoolbox/PsychSound/MOAL/wrap/alBufferData.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/alBufferData](https://psychtoolbox.org/docs/alBufferData) · 확인: 2026-12-25 · 관련: [alGenBuffers](alGenBuffers.md), [alDeleteBuffers](alDeleteBuffers.md), [alSourceQueueBuffers](alSourceQueueBuffers.md), [MOAL](MOAL.md)</sub>
