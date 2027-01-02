# PsychOculusVRCore('DescribeModuleFunctionsHelper') — 하위 명령 목록·도움말 조회

> 📘 원문 번역본: [PsychOculusVRCore('DescribeModuleFunctionsHelper') — 원문 충실 번역](../../docs-full-ko/PsychHardware/PsychOculusVRCore-DescribeModuleFunctionsHelper.md)

`PsychOculusVRCore` MEX 모듈이 지원하는 모든 하위 명령 이름 목록이나 특정 하위 명령의 상세 도움말 문자열을 셀 배열로 반환합니다.

## 자주 쓰는 예시

```matlab
subfuncs = PsychOculusVRCore('DescribeModuleFunctionsHelper');
helpParts = PsychOculusVRCore('DescribeModuleFunctionsHelper', 1, 'Open');
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `mode` | 도움말 조회 모드 (`1`=지정 하위 명령의 구문·도움말·관련 항목 3요소 셀 배열 반환) | 전체 이름 목록 반환 |
| `subfunctionName` | 도움말을 조회할 하위 명령 이름 문자열 | 지원하는 모든 하위 명령 이름 셀 배열 반환 |
| `subfunctionNames` *(반환)* | 하위 명령 이름 목록 셀 배열 또는 `[구문, 도움말, 같이 보기]` 3요소 셀 배열 | — |

## 주의할 점

- `mode=1`과 유효한 `subfunctionName`을 넘길 때 반환되는 내용은 명령창에서 `PsychOculusVRCore('subfunctionName?')`를 실행할 때와 동일합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychOculusVRCore-DescribeModuleFunctionsHelper](https://psychtoolbox.org/docs/PsychOculusVRCore-DescribeModuleFunctionsHelper) · 확인: 2026-12-25 · 관련: [PsychOculusVRCore](PsychOculusVRCore.md), [PsychOculusVRCore('Open')](PsychOculusVRCore-Open.md)</sub>
