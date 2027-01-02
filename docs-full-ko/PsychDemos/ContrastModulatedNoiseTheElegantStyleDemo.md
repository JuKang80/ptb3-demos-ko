# ContrastModulatedNoiseTheElegantStyleDemo — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/ContrastModulatedNoiseTheElegantStyleDemo
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [ContrastModulatedNoiseTheElegantStyleDemo — 이미징 파이프라인 대비 변조 노이즈 데모](../../docs/PsychDemos/ContrastModulatedNoiseTheElegantStyleDemo.md)

---

##### > Psychtoolbox > PsychDemos

```matlab
ContrastModulatedNoiseTheElegantStyleDemo([noisesize=512] [, staticnoise=0])
```

이 데모는 Psychtoolbox 이미징 파이프라인(imaging pipeline)과 고정밀 프레임버퍼를 사용하여 최신 그래픽 하드웨어에서 대비 변조 노이즈(contrast modulated noise)를 효율적으로 렌더링하는 방법을 보여 줍니다.

크기가 `noisesize` x `noisesize` 픽셀인 무작위 노이즈 직사각형 이미지를 생성한 뒤 디스플레이에 그립니다.

실시간으로 노이즈의 대비(contrast)를 변조하기 위해 Alpha 블렌딩 기법을 사용합니다. 이 데모에서는 마우스 포인터를 움직여 지름 50픽셀의 "변조 원판(modulation disk)"을 끌고 다닐 수 있습니다. 원판 내부의 노이즈는 나머지 이미지의 대비인 `bgcontrast`와 다른 대비 `fgcontrast`를 가집니다(`fgcontrast` 및 `bgcontrast`는 코드 상단을 참조하십시오).

왼쪽 및 오른쪽 방향키를 눌러 원판 내부의 대비를 0.01 단위로 감소시키거나 증가시킬 수 있습니다. 위쪽 방향키를 누르면 원판 내부의 대비를 외부 대비와 같게 설정합니다. `ESCAPE` 키를 누르면 데모가 종료됩니다.

선택 플래그 `staticnoise`를 `1`로 설정하면 매 프레임 변하는 노이즈 대신 정적(static) 노이즈 이미지를 렌더링합니다. 매 프레임마다 노이즈 텍스처를 다시 생성할 필요가 없으므로 더 빠릅니다.

작동 원리는 다음과 같습니다. 기본적으로 표준 `Screen` 2D 그리기 명령을 사용하여 Alpha 채널에 "대비 값 가중치 맵(contrast values weight map)"을 그려, Alpha 채널이 `0.0`과 `1.0` 사이의 대비 값을 인코딩하도록 합니다. 그런 다음 고정된 대비의 노이즈 텍스처를 프레임버퍼에 그리면, Alpha 블렌딩 하드웨어가 Alpha 채널의 값을 이용해 그려진 노이즈 텍스처의 대비를 변조해 줍니다.

**하드웨어 요구 사항:** ATI Radeon X-1000 이상, NVidia Geforce 6000 이상. 최대한의 성능을 위해서는 Radeon HD2000/3000/... 또는 Geforce-8000/9000/... 하드웨어가 권장됩니다!

표준 2D 그리기 명령에서 허용되는 대비 값은 MacOS/X에서는 `0.0`~`1.0` 범위로 제한되지만, MS-Windows나 GNU/Linux에서는 제한되지 않습니다. 정밀도는 16 bpc 부동소수점(소수점 이하 약 3자리 또는 약 1,024개의 식별 가능 수준)으로 설정됩니다. 최신 ATI HD-2000 및 NVidia Geforce 8000 하드웨어에서는 이 스크립트의 코드 한 줄만 변경하여 이 제한을 32 bpc 부동소수점(소수점 이하 6.5자리 또는 약 800만 개의 식별 가능 수준)으로 끌어올릴 수 있습니다.

---

- 원문 파일 경로: `Psychtoolbox/PsychDemos/ContrastModulatedNoiseTheElegantStyleDemo.m`
