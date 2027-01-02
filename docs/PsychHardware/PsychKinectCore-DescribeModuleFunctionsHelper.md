# PsychKinectCore('DescribeModuleFunctionsHelper') — 하위 명령 목록·도움말 조회 보조

> 📘 원문 번역본: [PsychKinectCore('DescribeModuleFunctionsHelper') — 원문 충실 번역](../../docs-full-ko/PsychHardware/PsychKinectCore-DescribeModuleFunctionsHelper.md)

`PsychKinectCore` 모듈이 지원하는 전체 하위 명령 이름이나 특정 하위 명령의 호출 구문·도움말·같이 보기 문자열을 셀 배열로 반환하는 내부 보조 명령입니다.

## 자주 쓰는 예시

```matlab
allCmds = PsychKinectCore('DescribeModuleFunctionsHelper');
helpInfo = PsychKinectCore('DescribeModuleFunctionsHelper', 1, 'Open');
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `mode` | 조회 모드(`1`이면 지정한 하위 명령의 구문·도움말·같이 보기 3요소 셀 배열 반환) | 생략 가능 |
| `subfunctionName` | 상세 도움말을 조회할 하위 명령 이름 문자열 | 전체 하위 명령 이름 셀 배열 반환 |
| `subfunctionNames` *(반환)* | 하위 명령 이름 목록 또는 3요소 도움말 셀 배열 | — |

## 주의할 점

- `mode=1`로 반환되는 3요소 셀 배열은 명령 창에서 `PsychKinectCore('Open?')`을 실행했을 때 표시되는 도움말 텍스트와 같습니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychKinectCore-DescribeModuleFunctionsHelper](https://psychtoolbox.org/docs/PsychKinectCore-DescribeModuleFunctionsHelper) · 확인: 2026-12-26 · 관련: [PsychKinectCore](PsychKinectCore.md), [PsychKinect](PsychKinect.md)</sub>
