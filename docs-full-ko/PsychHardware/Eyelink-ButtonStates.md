# Eyelink('ButtonStates') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Eyelink-ButtonStates
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Eyelink('ButtonStates') — 트래커 버튼 현재 상태 읽기](../../docs/PsychHardware/Eyelink-ButtonStates.md)

---

##### Psychtoolbox > Eyelink.{mex*} 하위 함수

```matlab
result = Eyelink('ButtonStates')
```

현재 알려진 모든 버튼의 상태를 읽습니다.
해당 버튼이 눌려 있으면 반환값의 대응 비트가 1로 설정됩니다.
LSB(최하위 비트)가 버튼 1이고, MSB(최상위 비트)가 버튼 16입니다.
현재는 8개의 버튼만 사용할 수 있습니다.

### 관련 항목 (See also)

`SendKeyButton`
