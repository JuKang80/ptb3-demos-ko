# Datapixx('SetDoutValues') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Datapixx-SetDoutValues
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Datapixx('SetDoutValues') — 디지털 출력 값 설정](../../docs/PsychHardware/Datapixx-SetDoutValues.md)

---

##### Psychtoolbox > Datapixx.{mex*} 하위 함수

```matlab
Datapixx('SetDoutValues', bitValues [, bitMask = hex2dec('00FFFFFF')]);
```

`bitMask`에서 설정된 24개 비트 각각에 대해, 해당 디지털 출력을 대응하는 `bitValues`의 값으로 설정합니다. `bitMask`의 기본값은 모든 비트가 활성화된 상태이므로, 생략하면 `bitValues`가 모든 디지털 출력을 덮어씁니다.

예시는 `DatapixxDout*Demo` 파일들을 참고하십시오.

### 관련 항목 (See also)

`GetDoutValues`, `SetDoutSchedule`, `EnableDoutDinLoopback`
