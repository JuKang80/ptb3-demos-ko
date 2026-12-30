# GetChar — 키보드 문자 입력 대기 및 읽기

> 📘 원문 번역본: [GetChar — 원문 충실 번역](../../docs-full-ko/PsychBasic/GetChar.md)

키보드에서 입력된 문자를 기다렸다가 첫 번째 반환값으로 돌려줍니다. 다른 작업을 수행하는 동안 백그라운드에서 문자 입력을 수집하는 용도에 쓰입니다.

## 자주 쓰는 예시

```matlab
ListenChar(2);                                  % 백그라운드 수집 시작 및 명령창 출력 억제
[typedChar, keyInfo] = GetChar;                 % 문자 입력 대기 후 문자와 부가 정보 반환
rawAsciiCode = GetChar(0, 1);                   % 부가 정보 없이 정수 ASCII 코드만 빠르게 반환
ListenChar(0);                                  % 키보드 입력을 명령창으로 복구
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `getExtendedData` | `0`이면 확장 타이밍·수정자 키 정보를 생략하고 `when`을 빈 값으로 반환해 속도 향상, `1`이면 `when` 구조체 채움 | `1` |
| `getRawCode` | `1`이면 입력 문자를 정수 ASCII 코드로 반환, `0`이면 `char` 형식으로 반환 | `0` |

반환값 `[ch, when]`은 입력된 문자(`ch`)와 시각·수정자 키 등 부가 정보 구조체(`when`)입니다. 호출 전 이미 큐에 쌓인 문자가 있으면 기다리지 않고 즉시 반환하며, `FlushEvents`로 비운 문자는 무시합니다.

## 주의할 점

- **타이밍 정밀도 주의**: `GetChar`는 문자 지향 방식이라 느리며, 특히 Java 기반 GUI 환경(R2025a 미만 MATLAB의 macOS·비-KDE Linux)에서는 Java 타임베이스 변환 오차로 `when.secs`가 `GetSecs`와 수십~수백 ms까지 어긋날 수 있습니다. 정밀한 반응시간 측정이나 트리거 동기화에는 `KbCheck`·`KbWait`·`KbQueue*`·`KbEventGet`을 사용합니다.
- **플랫폼·환경별 차이**: `when` 구조체의 유효 필드는 OS와 실행 환경(Octave, `-nojvm`, Windows Vista 이상 등)마다 다르므로 이식성이 중요하면 문자 코드 외 필드에 의존하지 않습니다. 비-US 키보드 레이아웃은 `help KbEventGet`의 국제 키보드 안내를, 세부 제약은 `help ListenChar`를 확인합니다.
- **Java GUI 및 `ListenChar(2)` 복구**: Java 기반 GUI에서는 `PsychJava`가 MATLAB 정적 `classpath.txt`에 등록돼 있어야 합니다(`help PsychJavaTrouble`). `ListenChar(2)`로 명령창 출력을 억제한 경우 종료 전 반드시 `ListenChar(0)` 또는 `ListenChar(1)`로 복구해야 하며(미복구 시 `CTRL+C`까지 키보드 미응답), 이 억제 기능은 `-nojvm`·Octave·MATLAB R2025a 이상 GUI에서는 동작하지 않습니다.

---
<sub>출처: [psychtoolbox.org/docs/GetChar](https://psychtoolbox.org/docs/GetChar) · 확인: 2026-12-25 · 관련: [ListenChar](ListenChar.md), [CharAvail](CharAvail.md), [FlushEvents](FlushEvents.md), [GetCharTest](../PsychTests/GetCharTest.md), [KbCheck](KbCheck.md), [KbWait](KbWait.md)</sub>
