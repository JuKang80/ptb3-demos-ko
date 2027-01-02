# Datapixx('GetDinDataOut') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Datapixx-GetDinDataOut
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Datapixx('GetDinDataOut') — DIN 핀 출력 구동값 조회](../../docs/PsychHardware/Datapixx-GetDinDataOut.md)

---

##### Psychtoolbox > Datapixx.{mex*} 하위 함수

```matlab
doutValues = Datapixx('GetDinDataOut');
```

DIN은 기본적으로 디지털 *입력* 시스템으로 의도되어 있지만, 이러한 I/O 방향을 반대로 전환하여 최대 3.3 V로 출력을 구동하는 것도 가능합니다. `GetDinDataOut`은 `SetDinDataDirection`으로 출력이 활성화된 각 핀에 구동되고 있는 데이터를 반환합니다.

예시는 `DatapixxDin*Demo` 파일들을 참고하십시오.

### 관련 항목 (See also)

`SetDinDataDirection`, `SetDinDataOut`
