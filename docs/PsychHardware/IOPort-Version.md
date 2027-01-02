# IOPort('Version') — IOPort 버전 정보 조회

> 📘 원문 번역본: [IOPort('Version') — 원문 충실 번역](../../docs-full-ko/PsychHardware/IOPort-Version.md)

설치된 `IOPort` MEX 드라이버의 버전 정보를 구조체(`struct`)로 반환합니다.

## 자주 쓰는 예시

```matlab
versionInfo = IOPort('Version');
disp(versionInfo);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `versionStruct` *(반환)* | `IOPort` 버전 정보가 담긴 MATLAB 구조체 | — |

## 주의할 점

- 실험 환경 로그를 남기거나 통신 문제를 진단할 때 사용 중인 `IOPort` 빌드 정보를 확인하는 용도로 활용합니다.

---
<sub>출처: [psychtoolbox.org/docs/IOPort-Version](https://psychtoolbox.org/docs/IOPort-Version) · 확인: 2026-12-23 · 관련: [IOPort](IOPort.md), [IOPort('Verbosity')](IOPort-Verbosity.md)</sub>
