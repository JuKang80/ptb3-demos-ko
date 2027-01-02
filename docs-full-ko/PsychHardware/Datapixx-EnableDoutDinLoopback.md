# Datapixx('EnableDoutDinLoopback') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Datapixx-EnableDoutDinLoopback
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Datapixx('EnableDoutDinLoopback') — DOUT-DIN 내부 루프백 켜기](../../docs/PsychHardware/Datapixx-EnableDoutDinLoopback.md)

---

##### Psychtoolbox > Datapixx.{mex*} 하위 함수

```matlab
Datapixx('EnableDoutDinLoopback');
```

디지털 출력에서 디지털 입력으로 이어지는 내부 루프백(loopback)을 활성화합니다. 이로 인해 디지털 출력 비트에 프로그래밍된 값이 해당하는 디지털 입력 비트에 나타납니다. 이 편리한 기능은 복잡한 트리거(trigger)나 기타 디지털 출력 파형을 개발할 때 유용합니다. 생성된 DOUT 파형은 DIN 로깅 시스템을 사용하여 검사할 수 있습니다.

예시는 `DatapixxDin*Demo` 파일들을 참고하십시오.

### 관련 항목 (See also)

`DisableDoutDinLoopback`, `GetDinStatus`
