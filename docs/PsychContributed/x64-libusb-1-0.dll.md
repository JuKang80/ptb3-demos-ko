# x64/libusb-1-0.dll — 64비트 Windows용 libusb 라이브러리

64비트 Windows 환경의 MATLAB·Octave·Python에서 64비트 `PsychHID`가 USB 장치와 통신하는 데 사용하는 `libusb-1.0.dll` 동적 라이브러리(LGPL v2+)입니다.

## 자주 쓰는 예시

```matlab
% 64비트 Windows용 libusb-1.0.dll 위치 확인
dir(fullfile(PsychtoolboxRoot, 'PsychContributed', 'x64', 'libusb-1.0.dll'));
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(공유 라이브러리)* | `Psychtoolbox/PsychContributed/x64/libusb-1.0.dll`에 위치하는 64비트 Windows DLL | — |

## 주의할 점

- 라이선스는 LGPL v2+이며, 원할 경우 공식 사이트(`https://libusb.info`)에서 더 최신 버전을 내려받아 교체할 수 있습니다.
- 32비트 Octave·Python 환경에서는 `x64/` 하위 폴더가 아닌 `PsychContributed/libusb-1.0.dll`을 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychContributed](https://psychtoolbox.org/docs/PsychContributed) · 확인: 2026-12-26 · 관련: [libusb-1-0.dll](libusb-1-0.dll.md), [PsychHID](../PsychHardware/PsychHID.md), [PsychContributed](PsychContributed.md)</sub>
