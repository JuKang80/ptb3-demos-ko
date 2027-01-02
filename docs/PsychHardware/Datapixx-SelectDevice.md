# Datapixx('SelectDevice') — 대상 VPixx 장치 선택

> 📘 원문 번역본: [Datapixx('SelectDevice') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Datapixx-SelectDevice.md)

VPixx 하드웨어 장치가 여러 대 연결된 환경에서 이후 작업의 대상이 될 특정 장치를 선택합니다.

## 자주 쓰는 예시

```matlab
selectedDevice = Datapixx('SelectDevice', 4);          % PROPixx Projector 선택
selectedDevice = Datapixx('SelectDevice', -1);         % 자동 선택(기본값)
selectedDevice = Datapixx('SelectDevice', 2, 'Lab1');  % 지정 이름의 VIEWPixx 선택
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `deviceType` | 장치 유형 코드(`-1` 자동, `1` DATAPixx CRT 드라이버, `2` VIEWPixx, `3` PROPixx Controller, `4` PROPixx Projector, `5` DATAPixx2, `6` TRACKPixx) | `-1` |
| `deviceName` | 같은 종류 장치가 여러 대일 때 특정 장치를 구분하는 고유 이름 | 생략 |
| `selectedDevice` *(반환)* | 선택된 장치 식별 값 | — |

## 주의할 점

- PROPixx와 PROPixx Controller처럼 여러 VPixx 장치가 함께 연결되어 있을 때 이후 호출이 향할 대상을 고정하는 데 씁니다.
- 같은 종류의 장치가 여럿일 때 쓸 고유 이름 부여 방법은 `support@vpixx.com`에 문의합니다.

---
<sub>출처: [psychtoolbox.org/docs/Datapixx-SelectDevice](https://psychtoolbox.org/docs/Datapixx-SelectDevice) · 확인: 2026-12-23 · 관련: [Datapixx](Datapixx.md), [Datapixx('Open')](Datapixx-Open.md)</sub>
