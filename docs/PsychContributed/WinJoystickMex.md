# WinJoystickMex — Windows 조이스틱 위치·버튼 조회 드라이버

Microsoft Windows 환경에서 조이스틱의 축 위치와 버튼 상태를 간단하게 조회하기 위한 경량 MEX 드라이버입니다.

## 자주 쓰는 예시

```matlab
% Windows에서 조이스틱 상태 조회 (PsychContributed 포함 MEX 드라이버)
[x, y, z, buttons] = WinJoystickMex(0);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `joystickId` | 조회할 Windows 조이스틱 장치 번호(0부터 시작) | 환경별 기본 장치 |

## 주의할 점

- Windows 전용으로 Mario Kleiner가 GPLv2 라이선스로 기여한 기초 수준의 드라이버입니다.
- `PsychContributed` 폴더 소속이므로 Psychtoolbox 공식 지원 및 보증 대상이 아니며, 정밀한 범용 HID 입력이 필요하면 `PsychHID`를 검토합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychContributed](https://psychtoolbox.org/docs/PsychContributed) · 확인: 2026-12-26 · 관련: [PsychContributed](PsychContributed.md), [PsychHID](../PsychHardware/PsychHID.md)</sub>
