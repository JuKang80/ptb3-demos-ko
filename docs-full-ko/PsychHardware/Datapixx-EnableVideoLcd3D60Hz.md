# Datapixx('EnableVideoLcd3D60Hz') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Datapixx-EnableVideoLcd3D60Hz
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Datapixx('EnableVideoLcd3D60Hz') — LCD 3D 60Hz 픽셀 극성 반전 켜기](../../docs/PsychHardware/Datapixx-EnableVideoLcd3D60Hz.md)

---

##### Psychtoolbox > Datapixx.{mex*} 하위 함수

```matlab
Datapixx('EnableVideoLcd3D60Hz');
```

액정 디스플레이(LCD)는 프레임 순차(frame-sequential) 3D와 같이 번갈아 나타나는 비디오 프레임에 두 개의 정적 이미지를 제시할 때 아티팩트(artifact)를 보일 수 있습니다. 이 아티팩트의 원인은 LCD 픽셀 극성 반전(pixel polarity inversion)과 관련이 있습니다. 액정 셀(liquid crystal cell)의 광 투과율은 셀에 인가되는 전압의 크기에 따라 달라집니다. 액정 셀은 직류(DC) 성분이 거의 없거나 전혀 없는 교류(AC) 전압으로 구동되도록 설계되었습니다. 따라서 셀 드라이버는 매 교대 비디오 프레임마다 셀 구동 전압의 극성을 반전시킵니다. 짝수 프레임과 홀수 프레임에서 픽셀이 동일한 세기로 프로그래밍되어 있는 한, 셀에는 순 DC 구동 전압이 걸리지 않습니다. 짝수 프레임과 홀수 프레임 사이의 작은 휘도 차이는 셀에 거의 영향을 주지 않으며, 짧은 시간(10–20 프레임 정도) 동안의 큰 휘도 차이 역시 셀에 영향을 주지 않는 것으로 보입니다. 그러나 더 긴 시간 동안 짝수 프레임과 홀수 프레임 사이에 큰 휘도 차이가 지속되면 픽셀의 액정 셀 내부에 DC 축적(DC buildup)이 발생합니다. 이로 인해 픽셀이 프로그래밍된 휘도를 정확하게 표시하지 못할 수 있으며, 이미지가 제거된 뒤에도 몇 초 동안 픽셀이 고착(stick)되어 디스플레이에 잔상(after-image)이 남을 수 있습니다.

VPixx Technologies는 픽셀 셀의 DC 균형을 유지하기 위한 전략을 개발했습니다. 매 비디오 프레임마다 셀 구동 전압의 극성을 바꾸는 대신, 두 프레임마다 한 번씩만 전압 극성을 반전시킬 수 있습니다. 이 기능은 이 루틴을 호출하여 활성화합니다. 정적이거나 느리게 움직이는 3D 이미지를 제시하거나 60 Hz 깜빡임(flickering) 자극을 제시하기 전에 이 루틴을 호출하십시오. 이후에는 반드시 `DisableVideoLcd3D60Hz`를 호출하여 정상 픽셀 구동으로 되돌려야 합니다. 이 기능은 120 Hz 주사율로 동작하는 VIEWPixx/3D에서만 지원된다는 점에 유의하십시오.

### 관련 항목 (See also)

`DisableVideoLcd3D60Hz`
