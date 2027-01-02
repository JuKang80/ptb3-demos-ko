# Datapixx('SetDinDataDirection') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Datapixx-SetDinDataDirection
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Datapixx('SetDinDataDirection') — 디지털 입력 방향 설정](../../docs/PsychHardware/Datapixx-SetDinDataDirection.md)

---

##### Psychtoolbox > Datapixx.{mex*} 하위 함수

```matlab
Datapixx('SetDinDataDirection', directionMask);
```

DIN은 원래 주로 디지털 *입력(input)* 시스템으로 설계되었지만, 이러한 I/O의 방향을 전환하여 최대 3.3V로 출력을 구동하는 것도 가능합니다. 특정 비트를 출력으로 구성하려면 `directionMask`에서 해당 비트를 설정하십시오.

예시는 `DatapixxSimonGame`, `DatapixxDin*Demo` 파일들을 참고하십시오.

### 관련 항목 (See also)

`SetDinDataOut`, `GetDinStatus`
