# PsychRTBox('Enable') — 이벤트 종류 감지·보고 켜기

RTBox에서 버튼 누름·뗌이나 외부 전자·빛·스캐너 트리거 등 지정한 종류의 이벤트 감지와 보고를 활성화하는 명령입니다.

## 자주 쓰는 예시

```matlab
oldSpec = PsychRTBox('Enable', boxHandle, 'light');  % 포토다이오드 빛 트리거 활성화
activeEvents = PsychRTBox('Enable', boxHandle);      % 현재 활성 이벤트 조회
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `handle` | RTBox 장치 핸들 | 열린 단일 박스 사용 |
| `eventspec` | 켤 이벤트 이름(`'press'`, `'release'`, `'pulse'`, `'light'`, `'tr'`, `'all'`) | 현재 켜진 이벤트 이름 조회 |

## 주의할 점

- 기본값으로는 `'press'`(푸시버튼 누름)만 활성화되어 있으며, `'tr'`은 DB-9 7번 핀의 스캐너 TTL 입력(펌웨어 v3.0+)을 감지합니다.
- `'Enable'`로 한 번 활성화한 트리거 입력은 이후 `'Start'`나 `'Clear'`를 호출할 때마다 자동으로 다시 무장됩니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychRTBox](https://psychtoolbox.org/docs/PsychRTBox) · 확인: 2026-12-24 · 관련: [PsychRTBox](PsychRTBox.md), [PsychRTBox('Disable')](PsychRTBox-Disable.md), [PsychRTBox('EngageLightTrigger')](PsychRTBox-EngageLightTrigger.md)</sub>
