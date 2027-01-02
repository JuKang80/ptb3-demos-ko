# Eyelink('GetTrackerVersion') — 연결된 트래커 버전 조회

> 📘 원문 번역본: [Eyelink('GetTrackerVersion') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Eyelink-GetTrackerVersion.md)

연결된 EyeLink 트래커의 세대 번호와 소프트웨어 버전 문자열을 반환합니다.

## 자주 쓰는 예시

```matlab
[version, versionString] = Eyelink('GetTrackerVersion');
fprintf('Tracker v%d: %s\n', version, versionString);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `version` *(반환)* | 트래커 세대 번호(`0`=미연결, `1`=EyeLink I, `2`=EyeLink II 이상) | — |
| `versionString` *(반환)* | `'EYELINK I'` 또는 `'EYELINK II x.xx'` 형식의 소프트웨어 버전 문자열 | — |

## 주의할 점

- 연결 상태를 확인한 뒤 트래커 세대·펌웨어 버전에 따라 명령 호환성을 분기할 때 활용합니다.

---
<sub>출처: [psychtoolbox.org/docs/Eyelink-GetTrackerVersion](https://psychtoolbox.org/docs/Eyelink-GetTrackerVersion) · 확인: 2026-12-23 · 관련: [Eyelink](Eyelink.md), [Eyelink('EDKVersion')](Eyelink-EDKVersion.md), [Eyelink('IsConnected')](Eyelink-IsConnected.md)</sub>
