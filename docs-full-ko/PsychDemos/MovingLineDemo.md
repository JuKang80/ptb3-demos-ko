# MovingLineDemo — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/MovingLineDemo
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [MovingLineDemo — 움직이는 선으로 CRT와 LCD 특성 비교하기](../../docs/PsychDemos/MovingLineDemo.md)

---

##### > Psychtoolbox > PsychDemos

```matlab
MovingLineDemo([xv=10][, twolines=0][, screenid=max])
```

화면 왼쪽에서 오른쪽으로 수평 이동하는 수직선 한 쌍 또는 단일 선을 무한히 반복해 표시합니다.

- `xv` (선택): 다시 그리기 주기(redraw cycle)당 픽셀 단위의 이동 속도를 정의합니다. 기본값은 주기당 `10`픽셀입니다.
- `twolines` (선택): 선 하나를 그릴지, 선 한 쌍을 그릴지 선택합니다. 기본값은 `twolines==0`으로 단일 선을 그립니다.
- `screenid` (선택): 표시에 사용할 디스플레이 화면을 선택합니다. 다중 디스플레이 구성에서는 보조 디스플레이가 기본값입니다.

오른쪽 마우스 버튼을 누르고 있으면 애니메이션이 일시 정지됩니다. 왼쪽 마우스 버튼을 누르면 데모가 종료됩니다.

선은 화면 위쪽의 검정색에서 시작해 아래쪽의 흰색으로 끝나는 회색조 그라데이션(greyscale gradient)을 보여 줍니다. 두 선은 `'xv'`픽셀만큼 떨어져 있습니다.

이 간단한 애니메이션의 목적은 CRT 모니터와 TFT 평판 디스플레이 장치가 움직이는 자극을 표시하는 방식의 차이를 보여 주는 것입니다. 디스플레이 기술 자체에 기인한 아티팩트(artifacts)와 시각 시스템의 지각 효과에 기인한 아티팩트를 모두 확인할 수 있습니다.

응답 속도가 빠른 임펄스형 디스플레이(impulse-type display)인 정상적인 CRT 모니터에서는 선명하고 또렷하게 분리된 한 쌍의 움직이는 선이 보여야 합니다. 반면 응답 지연(latency)이 크고 홀드형 디스플레이(hold-type display) 원리로 동작하는 LCD 디스플레이에서는 두 선이 크게 번지거나("smear") 흐려지며("blur"), 심지어 뚜렷이 구분되는 한 쌍의 선으로조차 보이지 않을 수 있습니다. 이는 디스플레이 기술의 기술적 한계와, 특정 유형의 움직이는 자극을 추적할 때 발생하는 원활 추적 안구 운동(smooth pursuit eye movements)과 홀드형 디스플레이 간의 "나쁜" 상호작용 때문입니다.

---

- 원문 파일 경로: `Psychtoolbox/PsychDemos/MovingLineDemo.m`
