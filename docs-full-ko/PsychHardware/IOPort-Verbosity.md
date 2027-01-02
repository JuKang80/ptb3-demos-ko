# IOPort('Verbosity') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/IOPort-Verbosity
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [IOPort('Verbosity') — 메시지 출력 수준 설정](../../docs/PsychHardware/IOPort-Verbosity.md)

---

##### Psychtoolbox > IOPort.{mex*} 하위 함수

```matlab
oldlevel = IOPort('Verbosity' [,level]);
```

오류/경고/상태 메시지의 출력 상세도(verbosity) 수준을 설정합니다. `level`은 선택적 인자로 새 verbosity 수준을 지정하며, `oldlevel`은 이전 verbosity 수준을 반환합니다. 지원되는 수준은 다음과 같습니다.

- `0` = 아무것도 출력하지 않음(침묵).
- `1` = 오류 출력.
- `2` = 경고도 함께 출력.
- `3` = 일부 정보도 함께 출력.
- `4` = 더 유용한 정보 출력(기본값).
- `>5` = 매우 상세하게 출력(주로 드라이버 자체의 디버깅 용도).

### 관련 항목 (See also)

(없음)
