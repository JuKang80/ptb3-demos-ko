# DKLDemo — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/DKLDemo
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [DKLDemo — DKL 색 공간 변환 및 등휘도 평면 데모](../../docs/PsychDemos/DKLDemo.md)

---

##### > Psychtoolbox > PsychDemos

```matlab
DKLDemo
```

DKL 색 공간(color space) 루틴을 시연합니다.
Figure 창에 DKL 등휘도 평면(isoluminant plane) 이미지를 생성합니다. 이 이미지는 보정(calibrated)되지 않았습니다.

이미지 크기와 색 공간을 정의하는 데 사용할 원추세포/휘도(cone/luminance) 데이터를 선택할 수 있습니다.

### 변경 이력

- `4/9/05` (`dhb`): 최초 작성.
- `5/26/11` (`dhb`): `PTB3TestCal`, `SetSensorColorSpace`를 사용하도록 업데이트. OS9 옵션 제거.
- `4/13/17` (`dhb`): 기본 원추세포 유형을 Stockman-Sharpe로 전환. 끝부분에 원추세포 대비 좌표(cone contrast coords)에서 DKL로의 변환 시연 코드 추가.
- `8/21/21` (`dhb`): 몇 가지 검사와 주석 추가. 이러한 경우 테스트가 더 견고해지도록 일부 수치를 덜 일반적인 값으로 조정.
- `4/13/22` (`dhb`): 미완성 주석 수정 및 끝부분에 일치 여부의 수치 검증 추가.

---

- 원문 파일 경로: `Psychtoolbox/PsychDemos/DKLDemo.m`
