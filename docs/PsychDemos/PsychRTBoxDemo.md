# PsychRTBoxDemo — RTBox 반응시간 버튼 상자 기본 데모

> 📘 원문 번역본: [PsychRTBoxDemo — 원문 충실 번역](../../docs-full-ko/PsychDemos/PsychRTBoxDemo.md)

`PsychRTBox` 함수로 고정밀 응답 장치인 "USTC - RTBox"를 제어하는 기본 사용법 데모입니다. 실시간 버튼 조회를 확인한 뒤 삐 소리에 반응하는 4시행 반응시간 과제를 사후 타임스탬프 수집 방식과 시행 내 실시간 보정 방식으로 각각 시연합니다.

## 자주 쓰는 예시

```matlab
PsychRTBoxDemo;   % USB에 연결된 RTBox 기본 테스트 및 4시행 반응시간 데모 실행
help PsychRTBox;  % PsychRTBox 드라이버 세부 명령어 확인
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(인자 없음)* | 호출 인자 없이 기본 설정으로 실행 | — |

## 주의할 점

- 호환되는 RTBox 장치가 컴퓨터 USB 포트에 연결되어 있고 FTDI Serial-Over-USB 드라이버가 정상 설치·구성되어 있어야 하며, 그렇지 않으면 시작에 실패합니다.
- 사후 수집 방식은 빠르고 정확하지만 세션 종료 후 결과를 받아야 하고, 시행 내 실시간 타임스탬프 수집 방식은 정확한 대신 시행마다 약 0.5초의 보정 시간이 추가됩니다.
- 고급 기능은 다른 RTBox 데모와 `help PsychRTBox`를 참고하며, 파일 위치는 `Psychtoolbox/PsychDemos/PsychRTBoxDemo.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychRTBoxDemo](https://psychtoolbox.org/docs/PsychRTBoxDemo) · 확인: 2026-12-26 · 관련: [PsychRTBox](../PsychHardware/PsychRTBox.md), [PsychRTBox-BoxSecs](../PsychHardware/PsychRTBox-BoxSecs.md), [PsychRTBox-ButtonDown](../PsychHardware/PsychRTBox-ButtonDown.md)</sub>
