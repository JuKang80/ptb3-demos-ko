# Eyelink('Verbosity') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Eyelink-Verbosity
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Eyelink('Verbosity') — 드라이버 메시지 출력 수준 설정](../../docs/PsychHardware/Eyelink-Verbosity.md)

---

##### Psychtoolbox > Eyelink.{mex*} 하위 함수

```matlab
oldlevel = Eyelink('Verbosity' [,level]);
```

오류/경고/상태 메시지의 출력 상세 수준(verbosity)을 설정합니다. `level`은 선택 인자로, 새로 설정할 출력 상세 수준입니다. `oldlevel`은 이전의 출력 상세 수준입니다. 지원되는 수준은 다음과 같습니다.

- `0`: 메시지를 출력하지 않습니다.
- `1`: 오류를 출력합니다.
- `2`: 경고도 함께 출력합니다.
- `3`: 일부 정보도 함께 출력합니다.
- `4`: 더 유용한 정보를 출력합니다(기본값).
- `>5`: 매우 상세하게 출력합니다(주로 드라이버 자체를 디버깅할 때 사용합니다).

### 참고 항목

(없음)
