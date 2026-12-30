# Gestalt — OS X 시스템 기능·버전 비트 조회

> 📘 원문 번역본: [Gestalt — 원문 충실 번역](../../docs-full-ko/PsychBasic/Gestalt.md)

OS X의 Macintosh 시스템 함수 `Gestalt`를 호출해 지정한 4문자 셀렉터에 해당하는 하드웨어·시스템 기능 정보를 32원소 `logical` 배열로 반환합니다.

## 자주 쓰는 예시

```matlab
archBits = Gestalt('sysa');                     % 시스템 아키텍처 기능 비트 조회
gestaltVersion = Gestalt('Version');            % Psychtoolbox Gestalt 모듈 버전 구조체 조회
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `selector` | 조회할 기능을 식별하는 4문자 셀렉터 문자열(예: `'sysa'`) 또는 모듈 정보 조회용 `'Version'` | 생략 불가 |

정상 조회 시 32원소 `logical` 배열을 반환하며, `'Version'` 입력 시 모듈 정보 구조체를, Carbon `Gestalt` 오류 시 `double` 오류 코드(`-5550`~`-5553`)를 반환합니다.

## 주의할 점

- OS X의 레거시 Carbon Gestalt Manager 기반 함수이며 Windows에서는 존재하지 않습니다(4문자 셀렉터 목록은 Apple Carbon Gestalt Manager Reference 참고).
- 호출에 실패하면 `logical` 배열 대신 `double` 오류 코드(`-5550` 알 수 없는 오류, `-5551` 미정의 셀렉터, `-5552` 중복 셀렉터, `-5553` 시스템 힙 부재)를 반환하므로 반환 자료형을 확인합니다.
- 대소문자를 구분하는 환경에서는 반드시 `Gestalt`로 호출합니다.

---
<sub>출처: [psychtoolbox.org/docs/Gestalt](https://psychtoolbox.org/docs/Gestalt) · 확인: 2026-12-26 · 관련: [Computer](../Screen/Computer.md)</sub>
