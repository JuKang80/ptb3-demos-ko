# PsychRTBox('Close') — 특정 RTBox 연결 닫기

지정한 RTBox 장치 핸들의 연결을 닫고 할당된 드라이버 자원을 해제하는 명령입니다.

## 자주 쓰는 예시

```matlab
PsychRTBox('Close', boxHandle);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `handle` | `PsychRTBox('Open')`으로 얻은 RTBox 장치 핸들 | 필수 |

## 주의할 점

- 열려 있는 모든 박스를 한 번에 정리하고 드라이버를 초기화하려면 `PsychRTBox('CloseAll')`을 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychRTBox](https://psychtoolbox.org/docs/PsychRTBox) · 확인: 2026-12-24 · 관련: [PsychRTBox](PsychRTBox.md), [PsychRTBox('Open')](PsychRTBox-Open.md), [PsychRTBox('CloseAll')](PsychRTBox-CloseAll.md)</sub>
