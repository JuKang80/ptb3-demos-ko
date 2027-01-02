# PsychRTBox('Disable') — 이벤트 종류 감지·보고 끄기

RTBox에서 지정한 종류의 버튼 또는 트리거 이벤트 감지와 보고를 비활성화하는 명령입니다.

## 자주 쓰는 예시

```matlab
oldSpec = PsychRTBox('Disable', boxHandle, 'release');  % 버튼 뗌 이벤트 비활성화
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `handle` | RTBox 장치 핸들 | 열린 단일 박스 사용 |
| `eventspec` | 끌 이벤트 종류(`'press'`, `'release'`, `'pulse'`, `'light'`, `'tr'`, `'all'`) | 현재 활성 설정 조회 |

## 주의할 점

- 박스를 연 직후 기본값으로는 푸시버튼 누름(`'press'`) 이벤트만 활성화되어 있습니다.
- 필요한 이벤트만 켜고 불필요한 트리거를 꺼 두면 이벤트 버퍼 잡음을 줄일 수 있습니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychRTBox](https://psychtoolbox.org/docs/PsychRTBox) · 확인: 2026-12-24 · 관련: [PsychRTBox](PsychRTBox.md), [PsychRTBox('Enable')](PsychRTBox-Enable.md), [PsychRTBox('GetSecs')](PsychRTBox-GetSecs.md)</sub>
