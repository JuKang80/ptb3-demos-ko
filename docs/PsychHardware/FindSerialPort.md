# FindSerialPort — 연결된 시리얼 포트 장치 이름 자동 탐색

> 📘 원문 번역본: [FindSerialPort — 원문 충실 번역](../../docs-full-ko/PsychHardware/FindSerialPort.md)

지정한 패턴이나 내장 기본 이름 목록으로 시스템에 연결된 시리얼 포트를 찾아 `IOPort`용 장치 문자열을 반환합니다.

## 자주 쓰는 예시

```matlab
portName = FindSerialPort([], 1, 1);
if ~isempty(portName)
    portHandle = IOPort('OpenSerialPort', portName);
end
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `portString` | 검색할 시리얼 포트 이름 또는 부분 문자열 | 내장 기본 포트 이름 목록으로 탐색 |
| `forIOPort` | 하위 호환용 레거시 플래그(항상 `IOPort`용 장치 문자열을 반환하며 무시됨) | `1` |
| `dontFail` | `0`=못 찾거나 여러 개 매칭 시 오류 중단, `1`=오류 없이 빈 배열 `[]` 또는 첫 번째 포트 반환 | `0` |
| `portNumber` *(반환)* | `IOPort('OpenSerialPort')`에 바로 넘길 수 있는 시리얼 포트 장치 문자열 | — |

## 주의할 점

- 기본값(`dontFail=0`)에서는 일치하는 포트가 없거나 2개 이상 발견되어 모호할 때 오류로 중단합니다.
- PR-650 계열 광도계와 함께 사용할 때의 세부 설정은 `FindSerialPort.m` 소스 주석을 참고합니다.

---
<sub>출처: [psychtoolbox.org/docs/FindSerialPort](https://psychtoolbox.org/docs/FindSerialPort) · 확인: 2026-12-23 · 관련: [IOPort](IOPort.md), [IOPort('OpenSerialPort')](IOPort-OpenSerialPort.md), [HoritaTitler('Open')](HoritaTitler-Open.md)</sub>
