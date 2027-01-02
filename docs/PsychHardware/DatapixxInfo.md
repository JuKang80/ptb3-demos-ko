# DatapixxInfo — 연결된 Datapixx 시스템 요약 출력

> 📘 원문 번역본: [DatapixxInfo — 원문 충실 번역](../../docs-full-ko/PsychHardware/DatapixxInfo.md)

연결된 모든 Datapixx 하드웨어 시스템의 구성과 상태 요약 정보를 MATLAB 명령창에 출력합니다.

## 자주 쓰는 예시

```matlab
DatapixxInfo();   % 모든 Datapixx 시스템 요약 출력
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(없음)* | 이 함수는 입력 인자와 반환값이 없습니다 | — |

## 주의할 점

- 호출 시 Datapixx 연결이 닫혀 있으면 자동으로 열었다가 출력 후 다시 닫고, 이미 열려 있으면 열린 상태를 그대로 유지합니다.

---
<sub>출처: [psychtoolbox.org/docs/DatapixxInfo](https://psychtoolbox.org/docs/DatapixxInfo) · 확인: 2026-12-23 · 관련: [Datapixx](Datapixx.md), [DatapixxBasic](DatapixxBasic.md), [DatapixxToolbox](DatapixxToolbox.md)</sub>
