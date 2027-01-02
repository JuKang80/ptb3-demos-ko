# IOPort('Verbosity') — 메시지 출력 수준 설정

> 📘 원문 번역본: [IOPort('Verbosity') — 원문 충실 번역](../../docs-full-ko/PsychHardware/IOPort-Verbosity.md)

`IOPort`의 오류·경고·상태 메시지 출력 상세도(verbosity)를 조회하거나 변경합니다.

## 자주 쓰는 예시

```matlab
oldLevel = IOPort('Verbosity', 1);    % 오류 메시지만 출력
IOPort('Verbosity', oldLevel);        % 이전 수준으로 복원
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `level` | 새 출력 수준(`0`=무출력, `1`=오류, `2`=경고 포함, `3`=일부 정보 포함, `4`=유용한 정보 포함 기본값, `5` 초과=드라이버 디버깅용) | 현재 수준 유지(조회만 수행) |
| `oldlevel` *(반환)* | 변경 전 출력 수준 | — |

## 주의할 점

- `level`을 `0`으로 설정하면 `IOPort('OpenSerialPort')`가 실패할 때 예외로 중단하지 않고 음수 핸들을 반환합니다.
- `5`를 초과하는 값은 드라이버 디버깅용으로 출력량이 매우 많으므로 평소에는 기본값(`4`) 이하를 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/IOPort-Verbosity](https://psychtoolbox.org/docs/IOPort-Verbosity) · 확인: 2026-12-23 · 관련: [IOPort](IOPort.md), [IOPort('OpenSerialPort')](IOPort-OpenSerialPort.md), [IOPort('Version')](IOPort-Version.md)</sub>
