# Datapixx('SetDinDataOutStrength') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Datapixx-SetDinDataOutStrength
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Datapixx('SetDinDataOutStrength') — 디지털 입력 핀 출력 구동 강도 설정](../../docs/PsychHardware/Datapixx-SetDinDataOutStrength.md)

---

##### Psychtoolbox > Datapixx.{mex*} 하위 함수

```matlab
Datapixx('SetDinDataOutStrength', strength);
```

DIN은 원래 주로 디지털 *입력(input)* 시스템으로 설계되었지만, 이러한 I/O의 방향을 전환하여 최대 3.3V로 출력을 구동하는 것도 가능합니다. `SetDinDataOutStrength`는 출력 구동 강도(output drive strength)를 대략적으로 제어할 수 있는 기능을 제공합니다. 한 가지 응용 예로는 조명 응답 버튼의 밝기(강도)를 제어하는 것이 있습니다.

- `strength`: `0`–`1` 범위 내에 있어야 합니다. 실제 구현에서는 전체 강도의 `1/16` 단위로 최소에서 최대까지 구동 강도를 변경합니다.

예시는 `DatapixxDin*Demo` 파일들을 참고하십시오.

### 관련 항목 (See also)

`SetDinDataDirection`, `SetDinDataOut`, `GetDinStatus`
