# libusb-1-0.dll — 32비트 Octave·Python용 libusb 라이브러리

Microsoft Windows 환경의 32비트 Octave·Python에서 USB HID 및 USB 장치 통신을 지원하는 `libusb-1.0.dll` 동적 라이브러리입니다.

## 자주 쓰는 예시

```matlab
% Psychtoolbox 루트의 PsychContributed 폴더 내 DLL 위치 확인
dir(fullfile(PsychtoolboxRoot, 'PsychContributed', 'libusb-1.0.dll'));
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(공유 라이브러리)* | `Psychtoolbox/PsychContributed/libusb-1.0.dll`에 위치하는 32비트 Windows DLL | — |

## 주의할 점

- 64비트 MATLAB·Octave·Python 환경에서는 루트의 이 파일이 아니라 `x64/libusb-1.0.dll`을 사용합니다.
- 대응하는 32비트·64비트 소스 코드는 Psychtoolbox 전체 소스의 `PsychSourceGL/Cohorts/libusb1-win32/` 폴더에 포함되어 있습니다(`help UseTheSource` 참고).

---
<sub>출처: [psychtoolbox.org/docs/PsychContributed](https://psychtoolbox.org/docs/PsychContributed) · 확인: 2026-12-26 · 관련: [x64/libusb-1-0.dll](x64-libusb-1-0.dll.md), [PsychHID](../PsychHardware/PsychHID.md), [PsychContributed](PsychContributed.md)</sub>
