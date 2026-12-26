# BitsPlusCSFDemo — 고비트 깊이 표시 모드 CSF 데모

- 원문: https://psychtoolbox.org/docs/BitsPlusCSFDemo
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성 (method 값 전부 포함)

```matlab
BitsPlusCSFDemo([screenid=max] [, gamma = 2.2][, method=0][, charttype=0])
```

14 bpc Mono++ 표시 모드와 비슷한 고비트 깊이 표시 모드가 표준 그래픽 하드웨어의 표준 8 bpc 표시 모드보다 나은 점을 보여 줘요. `charttype`이 0이면 Campbell-Robson CSF 차트를, 1이면 선형 강도 그라디언트를 표시해요. 기본으로는 CSF 차트가 나와요.

선택 인자 `method`는 표시 출력 모드를 골라요.

- 0: 일반 8비트 프레임버퍼로 출력해요. method 인자를 주지 않으면 기본값이에요.
- 1: 현대 하드웨어의 네이티브 10 bpc 프레임버퍼를 쓰려고 해요.
- 2: "PseudoGray"나 "Bitstealing"으로 알려진 방법을 출력에 써요.
- 3: Bits++ 박스의 Mono++ 표시 모드를 써요.
- 4: Xiangrui Li 등의 "VideoSwitcher" 비디오 감쇠 장치를 써요.
- 5: VPixx DataPixx 박스의 M16 표시 모드를 써요.
- 6: Linux에서 DCE 표시 엔진을 갖춘 현대 AMD 하드웨어의 네이티브 ~11 bpc 프레임버퍼를 쓰려고 해요.
- 7: 현대 AMD 하드웨어의 네이티브 최대 16 bpc 프레임버퍼를 쓰려고 해요.
- 8: 최근 하드웨어의 네이티브 16 bpc float 프레임버퍼를 쓰려고 해요.

선택 인자 `gamma`로 보정할 디스플레이의 초기 감마 값을 고를 수 있고, 나중에 대화식으로 바꿀 수 있어요. 선택 인자 `screenid`로 다중 디스플레이 구성에서 출력 디스플레이 id를 고를 수 있고, 기본으로는 보조 디스플레이가 선택돼요.

## 키보드 조작 키

스페이스 키를 누를 때마다 고 bpc 버전과 8 bpc 버전 사이를 번갈아 표시해 대비 해상도의 지각 가능한 차이를 보여 주려고 해요. ESCape 키는 데모를 종료해요. 왼쪽·오른쪽 커서 키로 감마 보정 설정을 바꿀 수 있어요. 데모는 감마 2.2인 디스플레이용 표준 거듭제곱 함수 감마 보정, 즉 gamma = 2.2인 out = in ^ (1/gamma)로 시작해요.

이 데모는 Cambridge Research Systems 지원 웹사이트의 Bits++ 샘플 코드 모음에 들어 있는 비슷한 C 데모에서 파생됐어요. 그 C 샘플을 대부분 복제하지만 작은 차이가 있어요. CSF 차트의 원 설명은 (확인하지 않았다고 적으며) Campbell, F. W. and Robson, J. G. (1968) Application of Fourier analysis to the visibility of gratings. Journal of Physiology (London) 197: 551-566에 있는 것으로 보인다고 해요.
