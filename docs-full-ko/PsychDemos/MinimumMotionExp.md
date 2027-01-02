# MinimumMotionExp — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/MinimumMotionExp
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [MinimumMotionExp — 최소 운동 휘도 측정 실험](../../docs/PsychDemos/MinimumMotionExp.md)

---

##### > Psychtoolbox > PsychDemos > PsychExampleExperiments

```matlab
MinimumMotionExp([writeResult=0])
```

최소 운동 휘도 측정(Minimum motion luminance measurement, Anstis 및 Cavanagh 방식)입니다. 빠르고 정밀하며 1 Hz 또는 1 cpd의 낮은 주파수에서도 잘 동작합니다. 선택적 감마 파일 입력 또는 기본값을 사용하는 독립 실행형 스크립트입니다.

여기서는 바람개비(windmill) 형태로 그려진 Cavanagh, MacLeod 및 Anstis(1987)의 정현파 최소 운동 자극(sinusoidal minimum motion stimulus)을 사용하여 빨강/초록 및 파랑/초록의 중심와(foveal) 또는 중심와 외(extrafoveal) 등휘도(equiluminance)를 측정합니다.

검사 자극의 한 성분은 첫 번째 형광체(phosphor)의 정점(peaks)이 두 번째 형광체의 골(troughs)과 일치하는 회전 사인파(rotary sine wave)입니다. 이는 공간과 시간 모두에서 코사인 위상(cosine phase)으로 역위상 변조(counterphase modulated)됩니다. 여기에 공간 및 시간 직교 위상(quadrature, 사인 위상)으로 "휘도 유인(luminance lure)" 격자가 더해집니다. 두 형광체의 상대적 휘도에 따라 자극은 시계 방향 또는 반시계 방향으로 움직이는 것처럼 보입니다. 마우스를 사용하여 두 형광체 강도의 비율을 조절합니다. 등휘도점(isoluminant point)은 움직임의 방향이 바뀌는 정확한 지점이며, 그 지점에서는 움직임이 역위상 깜빡임(counterphase flicker)으로 대체됩니다. 사용자는 초록에 대한 빨강 형광체 휘도, 초록에 대한 파랑 형광체 휘도, 또는 빨강에 대한 파랑 형광체 휘도 중 어느 것을 측정할지 선택합니다. 보고되는 값은 각 형광체가 최대 강도일 때의 형광체 휘도 비율입니다. 조절 도중 평균 자극 색도(chromaticity)와 휘도는 일정하게 유지됩니다.

자극은 CLUT 애니메이션(팔레트 모드, palette mode)으로 생성됩니다. `BPP`가 0이 아니면, DVI 비디오 출력이 CRS BitsPlusPlus 장치 또는 DataPixx/ViewPixx 장치를 거쳐 모니터로 중계되어 변조 깊이를 정밀하게 제어하고 그에 상응하는 정밀도의 휘도 추정치를 얻을 수 있다고 가정합니다. 그렇지 않으면 `BPP`를 `0`으로 설정합니다. 어느 경우든 Psychophysics Toolbox 3와 MATLAB 7.4 이상(또는 Octave 3.2 이상)이 필요합니다.

**참고(Note):** 결과 파일 기록 기능은 기본적으로 비활성화되어 있지만, "실제 실험(production setting)" 환경에서는 선택 인자 `'writeResult'`에 `1`을 전달하여 활성화할 수 있습니다.

이 스크립트는 UCSD의 Don MacLeod가 기여했으며, 지원되는 모든 운영체제에서의 이식성과 최적화된 속도를 위해 Mario Kleiner가 수정했습니다.

---

- 원문 파일 경로: `Psychtoolbox/PsychDemos/PsychExampleExperiments/MinimumMotionExp.m`
