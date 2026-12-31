# NameFrequency — 주파수(Hz)를 읽기 쉬운 단위 문자열로 변환

> 📘 원문 번역본: [NameFrequency — 원문 충실 번역](../../docs-full-ko/PsychOneliners/NameFrequency.md)

헤르츠(Hz) 단위의 주파수 숫자를 `MHz`, `GHz` 등 적절한 단위 접두사가 붙은 읽기 쉬운 문자열로 변환합니다.

## 자주 쓰는 예시

```matlab
computerInfo = Screen('Computer');
freqLabel = NameFrequency(computerInfo.hw.cpufreq);
freqDetailed = NameFrequency(computerInfo.hw.cpufreq, 6);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `fValue` | 문자열로 변환할 주파수 값 (Hz) | 필수 |
| `numDecimalPlaces` | 소수점 아래 표시할 자릿수 | `2` |

## 주의할 점

- 고정된 유효숫자(significant digits)가 아니라 지정한 소수점 자릿수 기준으로 반올림하므로, 엄밀한 유효숫자 표기가 필요한 과학적 보고 용도에는 적합하지 않습니다.
- 주로 `DescribeComputer`가 CPU 클록 주파수를 화면에 보기 좋게 출력할 때 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/NameFrequency](https://psychtoolbox.org/docs/NameFrequency) · 확인: 2026-12-26 · 관련: [Computer](../Screen/Computer.md)</sub>
