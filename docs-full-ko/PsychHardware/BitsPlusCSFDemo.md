# BitsPlusCSFDemo — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/BitsPlusCSFDemo
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [BitsPlusCSFDemo — 고비트 깊이 대비 민감도(CSF) 비교 데모](../../docs/PsychHardware/BitsPlusCSFDemo.md)

---

##### > Psychtoolbox > PsychHardware > BitsPlusToolbox > BitsPlusDemos

```matlab
BitsPlusCSFDemo([screenid=max] [, gamma = 2.2][, method=0][, charttype=0])
```

표준 그래픽 하드웨어의 기본 8 bpc 디스플레이 모드 대비 14 bpc Mono++ 디스플레이 모드 및 이와 유사한 고비트 깊이(high bit depth) 디스플레이 모드의 장점을 시연합니다. `charttype == 0`으로 설정하면 Campbell-Robson CSF 차트를 표시하고, `charttype == 1`로 설정하면 선형 강도 그라데이션(linear intensity gradient)을 표시합니다. 기본값으로는 CSF 차트가 표시됩니다.

선택적 인자 `'method'`는 서로 다른 디스플레이 출력 모드를 선택합니다:

- `method`가 `0`이면 일반 8비트 프레임버퍼(framebuffer)로 출력합니다. `method` 인자를 지정하지 않았을 때의 기본값입니다.
- `method`가 `1`이면 최신 하드웨어의 네이티브 10 bpc 프레임버퍼를 활용하려 시도합니다.
- `method`가 `2`이면 출력에 `"PseudoGray"` 또는 `"Bitstealing"`으로 알려진 방식을 사용합니다.
- `method == 3`이면 Bits++ 장치의 Mono++ 디스플레이 모드를 사용합니다.
- `method`가 `4`이면 Xiangrui Li 등의 `"VideoSwitcher"` 비디오 감쇠기(video attenuator) 장치를 사용합니다.
- `method == 5`이면 VPixx - DataPixx 장치의 M16 디스플레이 모드를 사용합니다.
- `method`가 `6`이면 Linux 환경의 DCE 디스플레이 엔진을 탑재한 최신 AMD 하드웨어의 네이티브 약 11 bpc 프레임버퍼를 활용하려 시도합니다.
- `method`가 `7`이면 최신 AMD 하드웨어의 네이티브 최대 16 bpc 프레임버퍼를 활용하려 시도합니다.
- `method`가 `8`이면 최신 하드웨어의 네이티브 16 bpc 부동소수점(float) 프레임버퍼를 활용하려 시도합니다.

선택적 매개변수 `'gamma'`는 보정할 디스플레이의 초기 감마(gamma) 값을 선택할 수 있게 해 줍니다. 이 값은 실행 중에도 대화식으로 변경할 수 있습니다.

선택적 매개변수 `'screenid'`는 다중 디스플레이 환경에서 출력 디스플레이의 ID를 선택할 수 있게 해 줍니다. 기본값으로는 보조 디스플레이가 선택됩니다.

### 키보드 제어 키

스페이스 키를 누를 때마다 화면이 고비트 깊이(high bpc) 버전과 8 bpc 버전 사이를 번갈아 전환하며, 대비 해상도(contrast resolution)의 지각적 차이를 확인할 수 있습니다. `ESCape` 키를 누르면 데모가 종료됩니다.

왼쪽 및 오른쪽 방향키로 감마 보정 설정을 변경할 수 있습니다. 데모는 감마가 2.2인 디스플레이를 위한 표준 거듭제곱 함수 감마 보정, 즉 `out = in ^ (1/gamma)` (`gamma = 2.2`) 상태로 시작합니다.

이 데모는 Cambridge Research Systems 지원 웹사이트의 Bits++ 샘플 코드 모음에 포함된 유사한 C 언어 데모에서 파생되었습니다. 해당 C 샘플을 대부분 그대로 재현하지만, 약간의 차이가 있습니다.

CSF 차트의 원래 기술은 다음 논문에 수록된 것으로 보입니다(미확인):
Campbell, F. W. and Robson, J. G. (1968) Application of Fourier analysis to the visibility of gratings. *Journal of Physiology (London)* 197: 551-566.

---

- 원문 파일 경로: `Psychtoolbox/PsychHardware/BitsPlusToolbox/BitsPlusDemos/BitsPlusCSFDemo.m`
