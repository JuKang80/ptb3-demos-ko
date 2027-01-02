# IOPort('DescribeModuleFunctionsHelper') — 하위 명령 목록·도움말 조회 보조

> 📘 원문 번역본: [IOPort('DescribeModuleFunctionsHelper') — 원문 충실 번역](../../docs-full-ko/PsychHardware/IOPort-DescribeModuleFunctionsHelper.md)

`IOPort` 모듈이 지원하는 전체 하위 명령 이름이나 특정 하위 명령의 호출 구문·도움말·관련 항목을 셀 배열로 반환하는 내부 보조 명령입니다.

## 자주 쓰는 예시

```matlab
allCmds = IOPort('DescribeModuleFunctionsHelper');
helpInfo = IOPort('DescribeModuleFunctionsHelper', 1, 'OpenSerialPort');
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `mode` | 조회 모드(`1`이면 지정한 하위 명령의 구문·도움말·같이 보기 3요소 셀 배열 반환) | 생략 가능 |
| `subfunctionName` | 상세 도움말을 조회할 하위 명령 이름 문자열 | 전체 하위 명령 이름 셀 배열 반환 |
| `subfunctionNames` *(반환)* | 하위 명령 이름 목록 또는 3요소 도움말 셀 배열 | — |

## 주의할 점

- `mode=1`로 얻는 3요소 셀 배열은 `IOPort('OpenSerialPort?')`로 출력되는 도움말 내용과 같습니다.
- 일반 스크립트에서는 이 보조 명령보다 명령 창에서 `IOPort` 또는 `IOPort('명령?')`을 직접 호출하는 편이 간편합니다.

---
<sub>출처: [psychtoolbox.org/docs/IOPort-DescribeModuleFunctionsHelper](https://psychtoolbox.org/docs/IOPort-DescribeModuleFunctionsHelper) · 확인: 2026-12-25 · 관련: [IOPort](IOPort.md), [IOPort('Version')](IOPort-Version.md), [IOPort('OpenSerialPort')](IOPort-OpenSerialPort.md)</sub>
