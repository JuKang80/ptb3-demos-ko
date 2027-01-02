# IOPort('Flush') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/IOPort-Flush
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [IOPort('Flush') — 쓰기 대기 데이터 전송 완료 대기](../../docs/PsychHardware/IOPort-Flush.md)

---

##### Psychtoolbox > IOPort.{mex*} 하위 함수

```matlab
IOPort('Flush', handle);
```

`handle`로 지정한 장치로 출력(쓰기) 대기 중인 모든 데이터를 비우고(flush), 쓰기가 완전히 끝날 때까지 기다립니다.

### 관련 항목 (See also)

`Flush`
