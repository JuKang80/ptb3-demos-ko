# ProceduralColorGratingDemo — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/ProceduralColorGratingDemo
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [ProceduralColorGratingDemo — 절차적 셰이더 이색(Color) 격자 데모](../../docs/PsychDemos/ProceduralColorGratingDemo.md)

---

##### > Psychtoolbox > PsychDemos

```matlab
ProceduralColorGratingDemo()
```

이색 격자(color grating) 절차적 셰이더 자극을 시연하는 데모입니다.

이 데모는 절차적 이색 격자(procedural color gratings) 사용법을 보여 줍니다. 이색 격자는 색 원천(color source)이 하나가 아니라 두 개입니다. 예를 들어 반대색 채널(opponent color channels)을 이해하는 데 유용한 자극 유형입니다. 표준 PTB 격자 셰이더는 이러한 유형의 격자를 생성할 수 없습니다. 이 절차적 셰이더는 사인파(sinusoidal) 또는 구형파(square wave) 격자를 생성할 수 있으며, 원형 조리개(radial aperture)를 설정할 수 있습니다.

### 선택적 입력 (Optional Inputs)

- `color1`: 격자의 첫 번째 색상이며 기본값은 빨강 `[1 0 0 1]`입니다.
- `color2`: 격자의 두 번째 색상이며 기본값은 초록 `[0 1 0 1]`입니다.
- `baseColor`: 대비(contrast)에 따라 `color1`과 `color2`가 블렌딩되는 기준 색상입니다. 일반적으로 PTB의 배경색으로 설정하며, 이 데모의 기본값은 배경색 `[0.5 0.5 0.5 1]`입니다.

### 변경 이력 (History)

- `01/03/2020`: 최초 버전 (Ian Andolina)

---

- 원문 파일 경로: `Psychtoolbox/PsychDemos/ProceduralColorGratingDemo.m`
