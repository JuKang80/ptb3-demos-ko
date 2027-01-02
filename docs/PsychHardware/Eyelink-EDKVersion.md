# Eyelink('EDKVersion') — eyelink_core 라이브러리 버전 조회

> 📘 원문 번역본: [Eyelink('EDKVersion') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Eyelink-EDKVersion.md)

현재 링크된 EyeLink Developers Kit(`eyelink_core` 라이브러리)의 버전 번호 문자열을 반환합니다.

## 자주 쓰는 예시

```matlab
edkVersion = Eyelink('EDKVersion');   % eyelink_core 버전 문자열 조회
disp(edkVersion);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `edkVersionString` *(반환)* | `eyelink_core` 라이브러리 버전 번호 문자열 | — |

## 주의할 점

- 호스트 SDK 버전(`EDKVersion`)과 트래커 본체 소프트웨어 버전(`GetTrackerVersion`)은 서로 다르므로 환경 점검 시 둘 다 확인합니다.

---
<sub>출처: [psychtoolbox.org/docs/Eyelink-EDKVersion](https://psychtoolbox.org/docs/Eyelink-EDKVersion) · 확인: 2026-12-23 · 관련: [Eyelink](Eyelink.md), [Eyelink('GetTrackerVersion')](Eyelink-GetTrackerVersion.md)</sub>
