# IOPort('Purge') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/IOPort-Purge
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [IOPort('Purge') — 읽기·쓰기 대기 데이터 버리기](../../docs/PsychHardware/IOPort-Purge.md)

---

##### Psychtoolbox > IOPort.{mex*} 하위 함수

```matlab
IOPort('Purge', handle);
```

`handle`로 지정한 장치에서 읽기 또는 쓰기를 위해 대기 중인 모든 데이터를 비웁니다(purge). 아직 읽지 않았거나 쓰지 않은 모든 데이터는 버려집니다.

### 관련 항목 (See also)

`Flush`
