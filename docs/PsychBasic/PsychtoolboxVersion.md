# PsychtoolboxVersion — 설치된 PTB 버전 문자열·정보 구조체 조회

> 📘 원문 번역본: [PsychtoolboxVersion — 원문 충실 번역](../../docs-full-ko/PsychBasic/PsychtoolboxVersion.md)

현재 사용 중인 Psychtoolbox 릴리스의 버전 문자열(`versionString`)과 세부 정보 구조체(`versionStructure`)를 반환합니다. 앞 세 숫자는 주 버전(major)·부 버전(minor)·패치 레벨(patch)을 나타냅니다.

## 자주 쓰는 예시

```matlab
[versionString, versionInfo] = PsychtoolboxVersion;
disp(versionString);                            % 현재 설치된 PTB 버전 문자열 출력
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(입력 인자 없음)* | 추가 인자 없이 호출해 `[versionString, versionStructure]` 반환 | — |

## 주의할 점

- **긴 실행 시간 주의**: 호출 완료까지 수 초에서 최대 1분 가까이 걸릴 수 있으므로 정밀 타이밍 구간이나 반복 루프 안에서 호출하지 않습니다.
- 배포 유형(`Flavor`)에서 `'beta'`는 역사적 명칭일 뿐 현재 공식 안정 릴리스(`'current'` 동의어)를 의미하며, `'trunk'`는 개발·디버깅용 프로토타입입니다. NeuroDebian·Git 설치 시 해당 출처가 기록됩니다.
- 개별 MEX 모듈의 버전과 고유 `build` 번호가 필요하면 `Screen('Version')`처럼 각 MEX의 내장 `'Version'` 명령을 호출합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychtoolboxVersion](https://psychtoolbox.org/docs/PsychtoolboxVersion) · 확인: 2026-12-25 · 관련: [PsychtoolboxDate](PsychtoolboxDate.md), [Version](../Screen/Version.md)</sub>
