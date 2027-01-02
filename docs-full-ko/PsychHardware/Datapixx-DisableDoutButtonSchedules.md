# Datapixx('DisableDoutButtonSchedules') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Datapixx-DisableDoutButtonSchedules
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Datapixx('DisableDoutButtonSchedules') — 버튼 연동 디지털 출력 스케줄 끄기](../../docs/PsychHardware/Datapixx-DisableDoutButtonSchedules.md)

---

##### Psychtoolbox > Datapixx.{mex*} 하위 함수

```matlab
Datapixx('DisableDoutButtonSchedules');
```

디지털 출력에서 디지털 입력으로 이어지는 내부 루프백(loopback)을 비활성화합니다. 이로 인해 디지털 입력에서 읽은 값은 DB-25 커넥터의 실제 값을 보고하게 됩니다.

예시는 `DatapixxDin*Demo` 파일들을 참고하십시오.

### 관련 항목 (See also)

`EnableDoutButtonSchedules`, `GetDoutStatus`
