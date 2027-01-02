# Eduloggers — Edulogger 장치 접근 함수 모음

> 📘 원문 번역본: [Eduloggers — 원문 충실 번역](../../docs-full-ko/PsychContributed/Eduloggers.md)

NeuLog(neulog.com) Edulogger 생체·환경 센서 장치에 접근해 데이터를 수집·검증·시각화하기 위한 사용자 기여 함수 폴더(`PsychContributed/Eduloggers`)입니다.

## 자주 쓰는 예시

```matlab
loggers = {'GSR', 'Pulse'};
output = EdulogRun(port, 20, 5, loggers);
fig = EdulogPlot(output, loggers);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(함수 모음 폴더)* | `EdulogRun`, `EdulogPlot`, `EdulogTest`, `EdulogClapTest` 함수 포함 | — |

## 주의할 점

- 실행 전 NeuLog API 소프트웨어가 설치·실행되어 있어야 하며, 연결 포트 번호는 NeuLog API 창에서 확인합니다.
- `PsychContributed` 하위 사용자 기여 도구이므로 Psychtoolbox 공식 지원 및 하위 호환성 보증 대상이 아닙니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychContributed](https://psychtoolbox.org/docs/PsychContributed) · 확인: 2026-12-26 · 관련: [EdulogRun](EdulogRun.md), [EdulogPlot](EdulogPlot.md), [EdulogTest](EdulogTest.md), [EdulogClapTest](EdulogClapTest.md), [PsychContributed](PsychContributed.md)</sub>
