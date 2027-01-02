# Bitwhacker — CMUBox가 지원하는 UBW32 직렬 응답 장치

StickOS 펌웨어를 탑재한 UBW32/Bitwhacker 마이크로컨트롤러를 시리얼 포트 기반 버튼·TTL 반응 박스로 활용하기 위한 장치 항목으로, PTB에서는 `CMUBox` 인터페이스를 통해 제어합니다.

## 자주 쓰는 예시

```matlab
boxHandle = CMUBox('Open', 'bitwhacker', '/dev/ttyACM0');  % Bitwhacker 연결 열기
evt = CMUBox('GetEvent', boxHandle, 1);                    % 버튼/TTL 이벤트 대기
CMUBox('Close', boxHandle);                                % 연결 닫기
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(별도 함수 아님)* | `CMUBox('Open', 'bitwhacker', ...)`의 `boxtype` 문자열로 지정 | — |

## 주의할 점

- `CMUBox`와 함께 사용할 때 `evt.state`는 버튼 번호를 직접 반환합니다(`0`=모두 뗌, `1`~`7`=TTL 입력 핀 A1~A7 상승, `8`~`9`=내장 `USER`/`PRG` 버튼).
- 한 번에 하나의 활성 버튼 또는 TTL 라인만 보고하며, `CMUBox('Open')`의 `debounceSecs`(기본 `0.030`초)와 `isInverted` 인자로 디바운스·논리 극성을 조정할 수 있습니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychHardware](https://psychtoolbox.org/docs/PsychHardware) · 확인: 2026-12-26 · 관련: [CMUBox](CMUBox.md), [CMUBox('Open')](CMUBox-Open.md), [CMUBox('GetEvent')](CMUBox-GetEvent.md)</sub>
