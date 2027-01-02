# Eyelink('DescribeModuleFunctionsHelper') — 하위 명령 목록·도움말 조회 보조

> 📘 원문 번역본: [Eyelink('DescribeModuleFunctionsHelper') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Eyelink-DescribeModuleFunctionsHelper.md)

`Eyelink` 모듈이 지원하는 전체 하위 명령 이름 목록이나 특정 하위 명령의 도움말 텍스트를 셀 배열로 반환합니다.

## 자주 쓰는 예시

```matlab
subfuncs = Eyelink('DescribeModuleFunctionsHelper');             % 전체 하위 명령 목록
helpCell = Eyelink('DescribeModuleFunctionsHelper', 1, 'OpenFile');  % 구문·도움말·관련 항목 3셀
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `mode` | 도움말 상세 반환 모드(`1`=구문·도움말·같이 보기 3원소 셀 배열 반환) | 생략 시 목록 모드 |
| `subfunctionName` | 도움말을 조회할 유효한 하위 명령 이름 문자열 | 전체 하위 명령 이름 셀 배열 반환 |
| `subfunctionNames` *(반환)* | 하위 명령 이름 목록 또는 3원소 도움말 셀 배열 | — |

## 주의할 점

- `mode=1`과 유효한 `subfunctionName`을 넘겨 받는 3원소 셀 배열(호출 구문, 도움말, 같이 보기)은 `Eyelink('subfunctionName?')`로 얻는 텍스트와 동일합니다.
- 일반 사용자가 직접 호출하기보다 문서화·자동 완성 도구에서 모듈 메타데이터를 추출할 때 활용합니다.

---
<sub>출처: [psychtoolbox.org/docs/Eyelink-DescribeModuleFunctionsHelper](https://psychtoolbox.org/docs/Eyelink-DescribeModuleFunctionsHelper) · 확인: 2026-12-25 · 관련: [Eyelink](Eyelink.md)</sub>
