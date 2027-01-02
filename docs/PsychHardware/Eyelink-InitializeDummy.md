# Eyelink('InitializeDummy') — 더미 모드로 Eyelink 초기화

> 📘 원문 번역본: [Eyelink('InitializeDummy') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Eyelink-InitializeDummy.md)

실제 EyeLink 트래커 연결 없이 디버깅용 더미(dummy) 모드로 Eyelink 시스템을 초기화합니다.

## 자주 쓰는 예시

```matlab
status = Eyelink('InitializeDummy', 'PsychEyelinkDispatchCallback');
if status ~= 0
    error('EyeLink 더미 초기화 실패');
end
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `displayCallbackFunction` | EyeLink 콜백을 처리할 경로상의 M 파일 이름(보통 `'PsychEyelinkDispatchCallback'`) | 콜백 미등록 |
| `status` *(반환)* | 초기화 결과(`0`=성공, `-1`=오류, 선택 반환값) | — |

## 주의할 점

- 트래커 하드웨어가 없는 개발 PC에서 실험 스크립트 흐름과 화면 표시를 테스트할 때 유용합니다.
- 더미 모드로 초기화되면 `Eyelink('IsConnected')`는 `-1`을 반환합니다.

---
<sub>출처: [psychtoolbox.org/docs/Eyelink-InitializeDummy](https://psychtoolbox.org/docs/Eyelink-InitializeDummy) · 확인: 2026-12-23 · 관련: [Eyelink](Eyelink.md), [Eyelink('Initialize')](Eyelink-Initialize.md), [Eyelink('IsConnected')](Eyelink-IsConnected.md), [Eyelink('Shutdown')](Eyelink-Shutdown.md)</sub>
