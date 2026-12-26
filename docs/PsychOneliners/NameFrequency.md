# NameFrequency

- **원문 URL**: https://psychtoolbox.org/docs/NameFrequency
- **확인 날짜**: 2026-12-26
- **번역 범위**: 공식 원문 기반 한국어 설명·요약 (호출 문법, 주파수 문자열 포맷팅 예시, 소수 자릿수 옵션 및 과학적 유효숫자 용도 제한)

## 개요

`NameFrequency`는 헤르츠(Hz) 단위의 주파수 숫자(`fValue`)를 받아 사람이 읽기 쉬운 단위 접두사(`MHz`, `GHz` 등)가 붙은 문자열로 변환하는 함수입니다. (공식 소스 경로: `Psychtoolbox/PsychOneliners/NameFrequency.m`)

```matlab
fName = NameFrequency(fValue, [numDecimalPlaces])
```

## 매개변수 및 반환값

| 이름 | 구분 | 설명 |
|---|---|---|
| `fValue` | 입력 | 변환할 주파수 값(단위: Hz) |
| `numDecimalPlaces` | 선택 입력 | 소수점 아래 표시할 자릿수(기본값: `2`) |
| `fName` | 반환 | 적절한 단위가 붙은 읽기 쉬운 주파수 문자열 |

## 사용 예시

```matlab
>> c = Screen('Computer');
>> c.hw.cpufreq
ans =
   999999997
>> NameFrequency(c.hw.cpufreq)
ans =
1.00 GHz
>> NameFrequency(c.hw.cpufreq, 6)
ans =
999.999997 MHz
```

## 주의사항

- 이 함수는 `DescribeComputer`가 CPU 클록 주파수를 보기 좋게 표시하기 위해 사용하는 보조 도구입니다.
- 고정된 유효숫자 정밀도(fixed precision in digits)가 아니라 **지정된 소수점 이하 자릿수** 기준으로 반올림해 표시하므로, 엄밀한 유효숫자 표기가 필요한 과학적 보고 용도에는 적합하지 않습니다.
- **[역주]** 원문 본문에 `"therfore"`(`therefore`의 오타) 및 `"typcially"`(`typically`의 오타)가 포함되어 있습니다.

## 관련 함수

- `Screen('Computer')`
