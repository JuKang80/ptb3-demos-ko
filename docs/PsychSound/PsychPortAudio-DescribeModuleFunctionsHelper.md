# PsychPortAudio('DescribeModuleFunctionsHelper') — 하위 명령 목록·도움말 조회 보조

> 📘 원문 번역본: [PsychPortAudio('DescribeModuleFunctionsHelper') — 원문 충실 번역](../../docs-full-ko/PsychSound/PsychPortAudio-DescribeModuleFunctionsHelper.md)

`PsychPortAudio` 모듈이 지원하는 모든 하위 명령 이름 목록을 반환하거나, 특정 하위 명령의 호출 구문·도움말·관련 항목 텍스트를 조회합니다.

## 자주 쓰는 예시

```matlab
subfunctionNames = PsychPortAudio('DescribeModuleFunctionsHelper');        % 전체 하위 명령 목록(셀 배열)
helpParts = PsychPortAudio('DescribeModuleFunctionsHelper', 1, 'Open');    % 'Open'의 구문·도움말·같이 보기(3원소 셀 배열)
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `mode` | `subfunctionName`과 함께 `1`을 전달하면 구문·도움말·같이 보기 3원소 셀 배열 반환 | 생략 가능 |
| `subfunctionName` | 상세 도움말을 조회할 하위 명령 이름 문자열 | 지원하는 모든 하위 명령 이름의 셀 배열 반환 |

## 주의할 점

- `mode = 1`과 유효한 `subfunctionName`을 함께 넘겨 얻는 3원소 셀 배열 내용은 `PsychPortAudio('subfunctionName?')`로 출력되는 도움말 문자열과 동일합니다.
- 공식 문법 표기에서는 모듈 자리가 일반화되어 `Modulename('DescribeModuleFunctionsHelper', ...)` 형태로 안내되며, 실제로는 `PsychPortAudio`를 모듈 이름으로 호출합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychPortAudio-DescribeModuleFunctionsHelper](https://psychtoolbox.org/docs/PsychPortAudio-DescribeModuleFunctionsHelper) · 확인: 2026-12-25 · 관련: [PsychPortAudio](PsychPortAudio.md), [Version](PsychPortAudio-Version.md)</sub>
