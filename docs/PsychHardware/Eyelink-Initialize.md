# Eyelink('Initialize') — Eyelink 및 이더넷 연결 초기화

> 📘 원문 번역본: [Eyelink('Initialize') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Eyelink-Initialize.md)

EyeLink 라이브러리와 이더넷 통신을 초기화하고 트래커와의 실제 연결을 엽니다.

## 자주 쓰는 예시

```matlab
status = Eyelink('Initialize', 'PsychEyelinkDispatchCallback');
if status ~= 0
    error('EyeLink 초기화 실패');
end
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `displayCallbackFunction` | EyeLink 콜백을 처리할 경로상의 M 파일 이름(보통 `'PsychEyelinkDispatchCallback'`) | 콜백 미등록 |
| `status` *(반환)* | 초기화 결과(`0`=성공, `-1`=오류, 선택 반환값) | — |

## 주의할 점

- `'PsychEyelinkDispatchCallback'`을 지정하면 캘리브레이션·카메라 이미지 등의 PTB 화면 표시 콜백이 자동으로 연결됩니다.
- 실제 트래커 장비 없이 개발·디버깅할 때는 `Eyelink('InitializeDummy')`를, 간편 초기화를 원할 때는 `EyelinkInit`을 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/Eyelink-Initialize](https://psychtoolbox.org/docs/Eyelink-Initialize) · 확인: 2026-12-23 · 관련: [Eyelink](Eyelink.md), [Eyelink('InitializeDummy')](Eyelink-InitializeDummy.md), [Eyelink('IsConnected')](Eyelink-IsConnected.md), [Eyelink('Shutdown')](Eyelink-Shutdown.md), [EyelinkInit](EyelinkInit.md)</sub>
