# PsychPortAudio('GetDevices') — 사용 가능한 오디오 장치 목록 조회

> 📘 원문 번역본: [PsychPortAudio('GetDevices') — 원문 충실 번역](../../docs-full-ko/PsychSound/PsychPortAudio-GetDevices.md)

시스템에서 사용 가능한 PortAudio 오디오 장치 정보를 구조체 배열 `devices`로 반환합니다. 특정 오디오 API 종류나 장치 인덱스만 골라 조회할 수도 있습니다.

## 자주 쓰는 예시

```matlab
devices = PsychPortAudio('GetDevices');           % 사용 가능한 모든 오디오 장치 조회
wasapiDevices = PsychPortAudio('GetDevices', 13); % Windows WASAPI 장치만 조회
deviceInfo = PsychPortAudio('GetDevices', [], 2); % 장치 인덱스 2의 정보 구조체만 조회
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `devicetype` | 열거할 오디오 서브시스템 코드 (`1`: DirectSound, `2`: MME, `5`: macOS CoreAudio, `7`: Linux OSS, `8`: Linux ALSA, `11`: WDMKS, `12`: Linux JACK, `13`: WASAPI, `16`: Linux PulseAudio) | 모든 장치 열거 |
| `deviceIndex` | 정보를 조회할 단일 장치 인덱스 (`devicetype`은 `[]`로 지정) | 조건에 맞는 모든 장치 반환 |

## 주의할 점

- **Windows**: 현재 `PsychPortAudio`에서 합리적으로 정확한 타이밍을 제공하는 API는 **WASAPI(`13`)** 뿐입니다. `WDMKS(11)`는 구형 Windows에서 저지연을 제공하지만, `DirectSound(1)`는 품질이 낮고 `MME(2)`는 저지연·정밀 타이밍 용도로 사용할 수 없습니다.
- **Linux / macOS**: macOS는 CoreAudio(`5`) 장치가 기본 표시됩니다. Linux에서는 ALSA(`8`)나 JACK(`12`)이 매우 낮은 지연과 우수한 타이밍을 제공하며, 오래된 OSS(`7`)는 성능이 떨어집니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychPortAudio-GetDevices](https://psychtoolbox.org/docs/PsychPortAudio-GetDevices) · 확인: 2026-12-23 · 관련: [Open](PsychPortAudio-Open.md), [GetDeviceSettings](PsychPortAudio-GetDeviceSettings.md), [GetOpenDeviceCount](PsychPortAudio-GetOpenDeviceCount.md)</sub>
