# PsychPortAudio('GetDevices') — 사용 가능한 오디오 장치 목록

- 원문: https://psychtoolbox.org/docs/PsychPortAudio-GetDevices
- 확인 날짜: 2026-12-23
- 번역 범위: 핵심 발췌·설명 재구성

```matlab
devices = PsychPortAudio('GetDevices' [, devicetype] [, deviceIndex]);
```

사용 가능한 PortAudio 장치마다 구조체 하나씩 담은 구조체 배열 `devices`를 반환해요. 선택 파라미터 `deviceIndex`를 주고 `devicetype`을 []로 두면, 인덱스가 `deviceIndex`인 장치 정보 구조체 하나만 반환해요.

각 구조체에는 해당 PortAudio 장치 정보가 들어 있어요. 선택 파라미터 `devicetype`으로 특정 클래스의 장치만 열거할 수 있어요.

- 1 = Windows/DirectSound
- 2 = Windows/MME
- 11 = Windows/WDMKS
- 13 = Windows/WASAPI
- 8 = Linux/ALSA
- 7 = Linux/OSS
- 12 = Linux/JACK
- 16 = Linux/PulseAudio
- 5 = macOS/CoreAudio

macOS에서는 보통 일급 오디오 서브시스템인 CoreAudio API 장치만 보여요. Linux에서는 ALSA, JACK, PulseAudio, OSS 중 고를 수 있어요. ALSA나 JACK은 매우 낮은 지연과 아주 좋은 타이밍을 제공하고, OSS는 오래된 시스템이라 성능이 떨어지고 널리 쓰이지 않아요. MS-Windows에서는 여러 오디오 서브시스템 중 고를 수 있어요. WASAPI(Windows-Vista 이후)나 WDMKS(Windows-2000/XP)가 괜찮은 지연을 제공해요. DirectSound는 하드웨어 지원이 있으면 그다음으로 나쁜 선택이에요. 다른 방법이 다 안 되면 MME만 남는데, 정확한 타이밍이나 낮은 지연에는 전혀 쓸 수 없는 API예요. 현재 PsychPortAudio는 WASAPI에서만 합리적으로 정확한 타이밍을 제공해요.

## 같이 보기
Open, GetDeviceSettings
