# NameFrequency — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/NameFrequency
> 확인 날짜: 2027-01-01
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [NameFrequency — 주파수(Hz)를 읽기 쉬운 단위 문자열로 변환](../../docs/PsychOneliners/NameFrequency.md)

---

##### > Psychtoolbox > PsychOneliners

```matlab
fName = NameFrequency(fValue, [numDecimalPlaces])
```

`NameFrequency`는 주파수(Hz 단위)를 입력받아 더 읽기 쉬운 형태로 표기한 문자열을 반환합니다. 예를 들면 다음과 같습니다.

```matlab
>> c=Screen('Computer');
>> c.hw.cpufreq

ans =

   999999997

>> NameFrequency(c.hw.cpufreq)

ans =

1.00 GHz

>> NameFrequency(c.hw.cpufreq,6)

ans =

999.999997 MHz

>>
```

기본적으로 `NameFrequency`는 소수점 아래 두 자리를 표시합니다. 다른 자릿수를 표시하려면 선택적 `numDecimalPlaces` 인자를 전달합니다.

`NameFrequency`는 `DescribeComputer`에서 CPU의 클록 주파수를 표기하기 위해 사용됩니다. 이 목적에 맞추어 고정된 유효숫자 정밀도(specified precision)가 아니라 지정한 소수점 자릿수(specified number of decimal places)로 주파수를 표시합니다. 따라서 일반적으로 고정된 자릿수 정밀도가 요구되는 과학 연구 용도에는 적합하지 않습니다.

---

### 관련 항목 (See also)

`NameBytes`, `DescribeComputer`

- 원문 파일 경로: `Psychtoolbox/PsychOneliners/NameFrequency.m`
