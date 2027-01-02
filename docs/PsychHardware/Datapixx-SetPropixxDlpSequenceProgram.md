# Datapixx('SetPropixxDlpSequenceProgram') — PROPixx DLP 시퀀서 설정

> 📘 원문 번역본: [Datapixx('SetPropixxDlpSequenceProgram') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Datapixx-SetPropixxDlpSequenceProgram.md)

비디오 비트 평면이 PROPixx의 LED 광엔진과 DLP 마이크로미러를 구동하는 시퀀서 모드를 선택합니다.

## 자주 쓰는 예시

```matlab
Datapixx('SetPropixxDlpSequenceProgram', 2);   % QUAD4X(4배 주사율, 최대 480Hz) 모드 설정
Datapixx('RegWrRd');
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `program` | 시퀀서 코드(`0`=RGB 일반, `1`=RB3D 입체 회색조, `2`=QUAD4X 4배 주사율, `5`=QUAD12X 12배 회색조, `6`=RGB 보정 고비트 깊이, `9`=GREY3X, `10`=GREY720) | `0` |

## 주의할 점

- `1`(RB3D)은 주사율 `120Hz` 이하만 지원하며 빨강·파랑 채널에 좌/우 눈 이미지를 담습니다.
- `2`(QUAD4X)는 4사분면을 최대 `480Hz`로 투사(좌상→우상→좌하→우하)하고, `5`(QUAD12X)는 4사분면×RGB 3채널을 최대 `1440Hz` 회색조로 투사합니다.
- `9`(GREY3X)는 `640×1080@360Hz` RGB 입력에 빈 프레임을 끼워 `1920×1080@720Hz` 회색조로 출력하고, `10`(GREY720)은 `1280×720@240Hz` RGB를 `720Hz` 회색조로 출력합니다.

---
<sub>출처: [psychtoolbox.org/docs/Datapixx-SetPropixxDlpSequenceProgram](https://psychtoolbox.org/docs/Datapixx-SetPropixxDlpSequenceProgram) · 확인: 2026-12-24 · 관련: [Datapixx](Datapixx.md), [Datapixx('SetGrayLEDCurrents')](Datapixx-SetGrayLEDCurrents.md)</sub>
