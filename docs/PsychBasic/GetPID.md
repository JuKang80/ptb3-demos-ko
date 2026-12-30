# GetPID — 현재 MATLAB 프로세스 ID 조회

> 📘 원문 번역본: [GetPID — 원문 충실 번역](../../docs-full-ko/PsychBasic/GetPID.md)

현재 실행 중인 MATLAB 프로세스의 프로세스 ID(PID)를 반환합니다. 내부적으로 POSIX 함수 `getpid`를 호출합니다.

## 자주 쓰는 예시

```matlab
processId = GetPID;                             % 현재 MATLAB 프로세스의 PID 조회
fprintf('Current PID: %d\n', processId);        % 로그나 파일명 구분 등에 활용
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(입력 인자 없음)* | 추가 인자 없이 호출해 현재 MATLAB 프로세스 ID 반환 | — |

## 주의할 점

- 내부적으로 POSIX `getpid` 호출에 기반해 현재 MATLAB 프로세스의 ID를 돌려줍니다.

---
<sub>출처: [psychtoolbox.org/docs/GetPID](https://psychtoolbox.org/docs/GetPID) · 확인: 2026-12-26 · 관련: [Priority](Priority.md), [Computer](../Screen/Computer.md)</sub>
