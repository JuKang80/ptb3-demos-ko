# PsychHID('CloseUSBDevice') — 범용 USB 장치 닫기

> 📘 원문 번역본: [PsychHID('CloseUSBDevice') — 원문 충실 번역](../../docs-full-ko/PsychHardware/PsychHID-CloseUSBDevice.md)

`PsychHID('OpenUSBDevice')`로 연 범용(generic) USB 장치 연결을 닫습니다.

## 자주 쓰는 예시

```matlab
usbHandle = PsychHID('OpenUSBDevice', hex2dec('09db'), hex2dec('0082'));
% USB 전송 수행
PsychHID('CloseUSBDevice', usbHandle);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `usbHandle` | 닫을 범용 USB 장치 핸들 | 열려 있는 모든 범용 USB 장치 닫기 |

## 주의할 점

- 실험 종료나 예외 처리 시 장치 핸들을 닫지 않으면 다른 프로그램이나 다음 실행에서 접근이 막힐 수 있으므로 `onCleanup` 등으로 해제합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychHID-CloseUSBDevice](https://psychtoolbox.org/docs/PsychHID-CloseUSBDevice) · 확인: 2026-12-23 · 관련: [PsychHID](PsychHID.md), [PsychHID('OpenUSBDevice')](PsychHID-OpenUSBDevice.md)</sub>
