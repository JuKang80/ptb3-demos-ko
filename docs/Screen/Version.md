# Screen('Version') — Screen 버전 정보 구조체 조회

> 📘 원문 번역본: [Screen('Version') — 원문 충실 번역](../../docs-full-ko/Screen/Version.md)

현재 설치된 `Screen`의 버전 정보를 MATLAB 구조체(`struct`)로 반환합니다.

## 자주 쓰는 예시

```matlab
screenVersion = Screen('Version');                 % Screen 버전 정보를 구조체로 조회
disp(screenVersion);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(입력 인자 없음)* | 추가 인자 없이 호출해 `Screen` 버전 정보 구조체 반환 | — |

## 주의할 점

- 공식 문서 시그니처는 반환 변수명으로 `struct`를 표기하지만, 실제 스크립트에서 `struct`를 변수명으로 쓰면 MATLAB 내장 함수 `struct()`가 가려지므로 `screenVersion` 같은 별도 변수명을 사용합니다.
- Psychtoolbox 전체 배포 버전 문자열이나 세부 이력이 필요하면 `PsychtoolboxVersion`을 함께 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/Screen-Version](https://psychtoolbox.org/docs/Screen-Version) · 확인: 2026-12-24 · 관련: [Computer](Computer.md), [PsychtoolboxVersion](../PsychBasic/PsychtoolboxVersion.md)</sub>
