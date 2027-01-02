# Datapixx('EnableVideoScanningBacklight') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Datapixx-EnableVideoScanningBacklight
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Datapixx('EnableVideoScanningBacklight') — VIEWPixx 스캐닝 백라이트 켜기](../../docs/PsychHardware/Datapixx-EnableVideoScanningBacklight.md)

---

##### Psychtoolbox > Datapixx.{mex*} 하위 함수

```matlab
Datapixx('EnableVideoScanningBacklight');
```

VIEWPixx에는 LCD 픽셀 갱신과 동기화되어 주사(scan)할 수 있는 LED 백라이트가 포함되어 있습니다. 스캐닝 백라이트(scanning backlight)는 LCD 픽셀의 상승 및 하강 시간(rise and fall time)으로 인해 발생하는 시각적 아티팩트를 줄여 줍니다.

### 관련 항목 (See also)

`DisableVideoScanningBacklight`, `SetVideoBacklightIntensity`
