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

최소 운동 휘도 측정(Minimum motion luminance measurement, Anstis and Cavanagh) 실험입니다. 빠르고 정밀하며 1 Hz 또는 1 cpd까지도 잘 동작합니다. 선택적 감마 파일 입력 또는 기본값을 사용하는 독립 실행 스크립트입니다.

Cavanagh, MacLeod 및 Anstis(1987)의 정현파 최소 운동 자극(여기서는 풍차(windmill) 모양으로 그려짐)을 사용해 중심와(foveal) 또는 중심와 외(extrafoveal) 영역의 빨강/초록(red/green) 및 파랑/초록(blue/green) 등휘도(equiluminance)를 측정합니다.

검사 자극의 한 성분은 회전하는 사인파(rotary sine wave)로, 첫 번째 형광체(phosphor)의 정점(peaks)이 두 번째 형광체의 골(troughs)과 일치합니다. 이 성분은 공간과 시간 모두에서 코사인 위상(cosine phase)으로 역위상 변조(counterphase modulated)됩니다. 여기에 공간적·시간적 직교 위상(quadrature, 사인 위상)으로 "휘도 유인(luminance lure)" 격자가 더해집니다. 두 형광체의 상대 휘도에 따라 자극은 시계 방향 또는 반시계 방향으로 움직이는 것처럼 보입니다. 마우스를 사용해 두 형광체 세기의 비율을 조절합니다. 등휘도점(isoluminant point)은 운동 방향이 바뀌는 정확한 지점이며, 그 지점에서는 운동이 역위상 깜빡임(counterphase flicker)으로 대체됩니다. 사용자는 초록 대비 빨강 형광체 휘도, 초록 대비 파랑 형광체 휘도, 또는 빨강 대비 파랑 형광체 휘도 중 무엇을 측정할지 선택합니다. 보고되는 값은 각 형광체가 최대 세기일 때의 형광체 휘도 비율입니다. 조절하는 동안 평균 자극 색도(chromaticity)와 휘도(luminance)는 일정하게 유지됩니다.

자극은 CLUT 애니메이션(팔레트 모드, palette mode)으로 생성됩니다. `BPP`가 0이 아니면 DVI 비디오 출력이 CRS `BitsPlusPlus` 장치나 `DataPixx`/`ViewPixx` 장치를 통해 모니터로 전달된다고 가정하며, 이를 통해 변조 깊이(modulation depths)를 미세하게 제어하고 그에 상응하는 정밀도로 휘도를 추정할 수 있습니다. 그렇지 않으면 `BPP`를 `0`으로 설정하십시오. 어느 경우든 Psychophysics Toolbox 3과 MATLAB 7.4 이상(또는 Octave 3.2 이상)이 필요합니다.

참고(Note): 결과 파일 저장은 기본적으로 비활성화되어 있지만, 실제 측정 환경("production setting")에서는 선택적 인자 `'writeResult'`를 `1`로 제공해 활성화할 수 있습니다.

이 스크립트는 UCSD의 Don MacLeod가 기여했습니다. 지원되는 모든 운영체제에서의 이식성과 최적화된 속도를 위해 Mario Kleiner가 수정했습니다.

---

- 원문 파일 경로: `Psychtoolbox/PsychDemos/PsychExampleExperiments/MinimumMotionExp.m`
