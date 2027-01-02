# PST (E-Prime) — 직렬 포트 버튼 반응 박스

Psychtoolbox의 `CMUBox` 드라이버가 지원하는 PST(E-Prime) 직렬 포트(serial port) 버튼 반응 박스입니다.

## 자주 쓰는 예시

```matlab
boxHandle = CMUBox('Open', 'pst', 'COM3');   % PST 반응 박스 열기
evt = CMUBox('GetEvent', boxHandle);         % 버튼 이벤트 조회
CMUBox('Close', boxHandle);                  % 연결 닫기
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(하드웨어 안내)* | `CMUBox`가 CMU 박스·Bitwhacker·fORP와 함께 지원하는 시리얼 반응 박스 | — |

## 주의할 점

- 실제 포트 열기, 이벤트 읽기, 필터링(`ReadFilterFlags=1`) 등 세부 제어는 `CMUBox`와 `IOPort('OpenSerialPort')` 문서를 참고합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychHardware](https://psychtoolbox.org/docs/PsychHardware) · 확인: 2026-12-26 · 관련: [PsychHardware](PsychHardware.md), [IOPort('OpenSerialPort')](IOPort-OpenSerialPort.md)</sub>
