# Datapixx('Is5VFault') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Datapixx-Is5VFault
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Datapixx('Is5VFault') — +5V 출력 과전류 여부 조회](../../docs/PsychHardware/Datapixx-Is5VFault.md)

---

##### Psychtoolbox > Datapixx.{mex*} 하위 함수

```matlab
is5VFault = Datapixx('Is5VFault');
```

VESA 및 Analog I/O +5V 핀이 500 mA보다 큰 전류를 끌어 쓰려고 하면 0이 아닌 값(non-0)을 반환합니다. Datapixx는 이러한 출력을 내부적으로 500 mA로 제한하여 단락(short circuit)으로부터 자체 보호합니다.

### 관련 항목 (See also)

`GetSupplyCurrent`
