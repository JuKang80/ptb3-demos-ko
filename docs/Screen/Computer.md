# Screen('Computer') — 현재 컴퓨터와 OS 환경 정보 조회

> 📘 원문 번역본: [Screen('Computer') — 원문 충실 번역](../../docs-full-ko/Screen/Computer.md)

현재 실행 중인 컴퓨터와 운영체제 환경 정보를 구조체 `comp`로 반환합니다.

## 자주 쓰는 예시

```matlab
comp = Screen('Computer');
disp(comp.system);      % 운영체제 버전 정보
disp(comp.gstreamer);   % GStreamer 컴파일 포함 여부
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| (없음) | 추가 인자 없이 호출합니다. | — |

전 플랫폼 공통 반환 필드(`comp`): `macintosh`, `windows`, `osx`, `linux`(OS 식별 플래그), `system`(OS 버전), `gstreamer`(GStreamer 포함 여부), `supported`(PTB 릴리스 시점 공식 지원·테스트 여부), `MACAddress`(이더넷 어댑터 MAC 주소).

## 주의할 점

- 위 공통 필드 외의 추가 필드나 하위 구조체는 플랫폼마다 달라 존재를 보장할 수 없으므로 스크립트에서 의존하지 않습니다.
- `supported`는 해당 PTB 릴리스 시점에 테스트되었다는 뜻일 뿐, 지원이 끝난 구버전 OS에 대한 기술 지원을 보장하지 않습니다.
- 구버전 다중 반환값 구문(`[model, owner, ...] = Screen('Computer')`)은 폐지되어 더 이상 지원하지 않습니다.

---
<sub>출처: [psychtoolbox.org/docs/Screen-Computer](https://psychtoolbox.org/docs/Screen-Computer) · 확인: 2026-12-25 · 관련: [IsOSX](../PsychOneliners/IsOSX.md), [IsWin](../PsychOneliners/IsWin.md), [IsLinux](../PsychOneliners/IsLinux.md)</sub>
