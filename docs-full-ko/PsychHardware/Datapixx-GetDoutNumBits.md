# Datapixx('GetDoutNumBits') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Datapixx-GetDoutNumBits
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Datapixx('GetDoutNumBits') — 디지털 출력 비트 수 조회](../../docs/PsychHardware/Datapixx-GetDoutNumBits.md)

---

##### Psychtoolbox > Datapixx.{mex*} 하위 함수

```matlab
doutNumBits = Datapixx('GetDoutNumBits');
```

Datapixx의 디지털 출력 비트 수를 반환합니다. 현재 Datapixx에는 24개의 디지털 출력이 있습니다. 이 중 16개의 디지털 출력은 정밀 디지털 파형 생성을 위해 최대 1 MHz로 스케줄링할 수 있습니다. 디지털 출력은 아이트래커(eye tracker)나 뇌파계(EEG) 같은 외부 자극 및 데이터 수집 시스템의 정밀 트리거링에도 사용할 수 있습니다.

예시는 `DatapixxDout*Demo` 파일들을 참고하십시오.

### 관련 항목 (See also)

`SetDoutValues`, `SetDoutSchedule`
