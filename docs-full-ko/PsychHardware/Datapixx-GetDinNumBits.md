# Datapixx('GetDinNumBits') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Datapixx-GetDinNumBits
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Datapixx('GetDinNumBits') — 디지털 입력 비트 수 조회](../../docs/PsychHardware/Datapixx-GetDinNumBits.md)

---

##### Psychtoolbox > Datapixx.{mex*} 하위 함수

```matlab
dinNumBits = Datapixx('GetDinNumBits');
```

Datapixx의 디지털 입력 비트 수를 반환합니다. 현재 Datapixx에는 24개의 디지털 입력이 있습니다. 이 중 16개의 디지털 입력은 마이크로초 정밀도의 타임태그(timetag)와 함께 상태 전환을 로깅할 수 있습니다.

예시는 `DatapixxDin*Demo` 파일들을 참고하십시오.

### 관련 항목 (See also)

`GetDinValues`, `SetDinDataDirection`, `EnableDinLogging`
