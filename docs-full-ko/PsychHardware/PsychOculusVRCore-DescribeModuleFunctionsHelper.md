# PsychOculusVRCore('DescribeModuleFunctionsHelper') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/PsychOculusVRCore-DescribeModuleFunctionsHelper
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [PsychOculusVRCore('DescribeModuleFunctionsHelper') — 하위 명령 목록·도움말 조회](../../docs/PsychHardware/PsychOculusVRCore-DescribeModuleFunctionsHelper.md)

---

##### Psychtoolbox > PsychOculusVRCore.{mex*} 하위 함수

```matlab
subfunctionNames = Modulename('DescribeModuleFunctionsHelper' [, mode] [, subfunctionName]);
```

선택 인자 `subfunctionName`을 생략하면 이 모듈이 지원하는 모든 하위 함수 이름을 담은 문자열 셀 배열(cell array of strings)을 반환합니다. `subfunctionName`이 해당 모듈의 유효한 하위 함수 이름 문자열이고 `mode`가 `1`이면, 그 함수의 상세 구문(syntax), 도움말(help), 관련 항목(see also) 문자열을 담은 3개 원소의 문자열 셀 배열을 반환합니다. 이는 `Modulename('subfunctionName?')`를 호출했을 때 얻는 텍스트와 같습니다.

### 관련 항목

(없음)
