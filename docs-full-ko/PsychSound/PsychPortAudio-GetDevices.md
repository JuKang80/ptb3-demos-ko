# PsychPortAudio('GetDevices') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/PsychPortAudio-GetDevices
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [PsychPortAudio('GetDevices') — 사용 가능한 오디오 장치 목록 조회](../../docs/PsychSound/PsychPortAudio-GetDevices.md)

---

##### Psychtoolbox > PsychPortAudio.{mex*} 하위 함수

```matlab
devices = PsychPortAudio('GetDevices' [, devicetype] [, deviceIndex]);
```

사용 가능한 각 PortAudio 장치당 하나의 구조체로 구성된 구조체 배열 `'devices'`를 반환합니다.

선택적 매개변수 `'deviceIndex'`를 제공하고 선택적 매개변수 `'devicetype'`을 `[]`로 설정하면, 인덱스가 `'deviceIndex'`인 장치에 대한 정보만 담은 단일 구조체를 반환합니다.

각 구조체에는 해당 PortAudio 장치에 관한 정보가 담겨 있습니다. 선택적 매개변수 `'devicetype'`을 사용하여 특정 클래스의 장치만 열거할 수 있습니다:

- `1` = Windows/DirectSound
- `2` = Windows/MME
- `11` = Windows/WDMKS
- `13` = Windows/WASAPI
- `8` = Linux/ALSA
- `7` = Linux/OSS
- `12` = Linux/JACK
- `16` = Linux/PulseAudio
- `5` = macOS/CoreAudio

macOS에서는 대개 일급 오디오 서브시스템인 CoreAudio API용 장치만 보입니다. Linux에서는 ALSA, JACK, PulseAudio, OSS 중에서 선택할 수 있습니다. ALSA 또는 JACK은 매우 낮은 지연 시간과 매우 뛰어난 타이밍을 제공하며, OSS는 기능이 떨어지고 더 이상 널리 쓰이지 않는 구식 시스템입니다. MS-Windows에서는 여러 다른 오디오 서브시스템 중 선택할 수 있습니다. WASAPI(Windows Vista 이상) 또는 WDMKS(Windows 2000/XP)는 무난한 지연 시간을 제공합니다.

DirectSound를 지원하는 하드웨어가 있다면 DirectSound가 그다음으로 나쁜 선택입니다.

다른 모든 방법이 실패하면 MME만 남게 되는데, 이는 정밀하거나 저지연인 타이밍 용도로는 전혀 사용할 수 없는 API입니다. 현재의 PsychPortAudio는 WASAPI를 사용할 때만 합리적으로 정밀한 타이밍을 제공합니다.

### 관련 항목 (See also)

[Open](PsychPortAudio-Open.md), `GetDeviceSettings`
