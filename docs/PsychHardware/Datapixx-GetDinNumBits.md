# Datapixx('GetDinNumBits') — 디지털 입력 비트 수 조회

> 📘 원문 번역본: [Datapixx('GetDinNumBits') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Datapixx-GetDinNumBits.md)

연결된 Datapixx 장치의 디지털 입력(DIN) 비트 수를 반환하는 하위 명령입니다.

## 자주 쓰는 예시

```matlab
Datapixx('Open');
numDinBits = Datapixx('GetDinNumBits');  % 디지털 입력 비트 수 조회
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `dinNumBits` *(반환)* | 장치에 탑재된 디지털 입력 비트 수 | — |

## 주의할 점

- 표준 Datapixx에는 디지털 입력 24비트가 있으며, 그중 16비트는 마이크로초 정밀 타임태그와 함께 상태 전이를 로그로 기록할 수 있습니다.
- 입력 읽기 및 버튼 박스 로깅 예제는 `DatapixxDin*Demo` 파일들을 참고합니다.

---
<sub>출처: [psychtoolbox.org/docs/Datapixx-GetDinNumBits](https://psychtoolbox.org/docs/Datapixx-GetDinNumBits) · 확인: 2026-12-23 · 관련: [Datapixx](Datapixx.md), [Datapixx('GetDinValues')](Datapixx-GetDinValues.md), [Datapixx('SetDinDataDirection')](Datapixx-SetDinDataDirection.md), [Datapixx('SetDinLog')](Datapixx-SetDinLog.md)</sub>
