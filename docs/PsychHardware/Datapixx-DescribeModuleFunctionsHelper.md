# Datapixx('DescribeModuleFunctionsHelper') — 하위 명령 목록 및 도움말 조회

> 📘 원문 번역본: [Datapixx('DescribeModuleFunctionsHelper') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Datapixx-DescribeModuleFunctionsHelper.md)

`Datapixx` 모듈이 지원하는 모든 하위 명령 이름을 셀 배열로 가져오거나, 특정 하위 명령의 호출 구문·도움말·관련 항목을 반환하는 보조 명령입니다.

## 자주 쓰는 예시

```matlab
subCommands = Datapixx('DescribeModuleFunctionsHelper');
helpInfo = Datapixx('DescribeModuleFunctionsHelper', 1, 'Open');
disp(helpInfo{1});                  % 'Open' 하위 명령의 호출 구문 출력
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `mode` | `1` 전달 시 지정 하위 명령의 구문·도움말·관련 항목 3원소 셀 배열 반환 | 전체 하위 명령 목록 반환 |
| `subfunctionName` | 도움말을 조회할 유효한 하위 명령 이름 문자열(예: `'Open'`) | 전체 하위 명령 목록 반환 |

## 주의할 점

- `mode`에 `1`과 유효한 `subfunctionName`을 함께 전달하면 `Datapixx('subfunctionName?')`와 동일한 내용의 3원소 셀 배열을 얻을 수 있습니다.
- `subfunctionName`을 생략하면 모듈의 모든 하위 명령 이름 목록이 문자열 셀 배열로 반환됩니다.

---
<sub>출처: [psychtoolbox.org/docs/Datapixx-DescribeModuleFunctionsHelper](https://psychtoolbox.org/docs/Datapixx-DescribeModuleFunctionsHelper) · 확인: 2026-12-25 · 관련: [Datapixx](Datapixx.md), [Datapixx('Open')](Datapixx-Open.md)</sub>
