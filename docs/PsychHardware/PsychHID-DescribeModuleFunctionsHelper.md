# PsychHID('DescribeModuleFunctionsHelper') — 하위 명령 목록·도움말 조회 보조

> 📘 원문 번역본: [PsychHID('DescribeModuleFunctionsHelper') — 원문 충실 번역](../../docs-full-ko/PsychHardware/PsychHID-DescribeModuleFunctionsHelper.md)

`PsychHID` 모듈이 지원하는 전체 하위 명령 이름이나 특정 하위 명령의 호출 구문·도움말·같이 보기 문자열을 셀 배열로 반환하는 내부 보조 명령입니다.

## 자주 쓰는 예시

```matlab
allCmds = PsychHID('DescribeModuleFunctionsHelper');
helpInfo = PsychHID('DescribeModuleFunctionsHelper', 1, 'Devices');
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `mode` | 조회 모드(`1`이면 지정한 하위 명령의 구문·도움말·같이 보기 3요소 셀 배열 반환) | 생략 가능 |
| `subfunctionName` | 상세 도움말을 조회할 하위 명령 이름 문자열 | 전체 하위 명령 이름 셀 배열 반환 |
| `subfunctionNames` *(반환)* | 하위 명령 이름 목록 또는 3요소 도움말 셀 배열 | — |

## 주의할 점

- `mode=1`로 반환되는 3요소 셀 배열은 명령 창에서 `PsychHID('Devices?')`를 실행했을 때 출력되는 텍스트와 같습니다.
- 일반 개발 중에는 이 보조 명령 대신 `PsychHID` 또는 `PsychHID('명령?')`을 직접 호출하는 편이 편리합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychHID-DescribeModuleFunctionsHelper](https://psychtoolbox.org/docs/PsychHID-DescribeModuleFunctionsHelper) · 확인: 2026-12-25 · 관련: [PsychHID](PsychHID.md), [PsychHID('Devices')](PsychHID-Devices.md)</sub>
