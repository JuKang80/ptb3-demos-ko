# ProceduralGaborDemo — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/ProceduralGaborDemo
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [ProceduralGaborDemo — 절차적 텍스처로 Gabor 패치 빠르게 그리기](../../docs/PsychDemos/ProceduralGaborDemo.md)

---

##### > Psychtoolbox > PsychDemos

```matlab
ProceduralGaborDemo([benchmark=0][, nonsymmetric=0])
```

이 데모는 절차적 텍스처 매핑(procedural texture mapping)을 사용해 Gabor 패치를 빠르게 그리는 방법을 시연합니다. GLSL 셰이딩 언어와 정점·프래그먼트 셰이더(vertex- and fragment-shaders)를 지원하는 하드웨어에서만 동작합니다.

Gabor 패치는 텍스처에 미리 인코딩되지 않고, 대신 그래픽 프로세서(GPU)에서 실행되는 작은 알고리즘인 절차적 텍스처 셰이더(procedural texture shader)로 계산됩니다. 이 방식은 매우 빠르고 효율적입니다! Gabor 패치의 모든 매개변수를 개별적으로 설정할 수 있습니다.

기본적으로(선택적 `'nonsymmetric'` 플래그를 지정하지 않거나 `0`으로 설정한 경우) 대칭 원형 Gabor(symmetric circular gabors)만 그립니다. 플래그를 `1`로 설정하면 종횡비가 1이 아닌 Gabor(`aspect ratio ~= 1`), 즉 타원형 Gabor(elliptical gabors)도 함께 그립니다. 그리기를 대칭 Gabor로 제한하면 그리기 속도를 추가로 높일 수 있으므로(MacBookPro 2세대 기준 약 15% 향상), 최고 속도가 필요한("need for speed™") 경우 유용할 수 있습니다.

이 데모는 속도 벤치마크이자 정확도 검증(correctness test) 도구입니다. 선택적 `benchmark` 플래그를 `2`로 설정해 실행하면, 루프를 돌며 GPU(새 방식)와 MATLAB 코드 양쪽으로 Gabor 패치를 반복해 그린 뒤 이미지를 다시 읽어 들여 검증하고, 기존 MATLAB 방식과 새 GPU 방식 간의 최대 오차(maximum error)를 평가합니다. 최대 오차 값과 그래프로 표시되는 오차 맵(error map)을 통해 현재 환경에서 절차적 셰이딩이 올바르게 동작하는지, 그리고 목적에 충분한 정확도를 제공하는지 평가할 수 있습니다. 벤치마크 모드(플래그 `1`)에서는 Gabor를 가능한 한 빠르게 그려 시스템이 Gabor를 그릴 수 있는 최대 속도를 측정합니다.

기본 설정인 `benchmark == 0`에서는 깔끔하게 그려진 Gabor를 그냥 표시합니다.

OS/X 10.4.11 환경의 Radeon X1600 탑재 MacBookPro 기준 대표 결과:
- 정확도: MATLAB 기준 코드 대비 오차는 `0.0005536900`, 즉 약 2000분의 1 수준으로 11비트 DAC 해상도의 그래픽 시스템에서 완벽한 표시에 해당합니다. 오차는 공간 주파수(spatial frequency)와 절대 진폭(absolute magnitude)에 비례하므로 일반적인 실제 자극에서는 오차가 보통 더 작습니다. 이 수치는 이 스크립트에 하드코딩된 설정 기준의 오차입니다.
- 대표 속도는 초당 2800프레임입니다.
- Radeon HD 2400 XT의 오차는 `0.0000842185`, 즉 약 11000분의 1 수준으로 13비트 DAC 해상도의 그래픽 시스템에서 완벽한 표시에 해당합니다.
- OS/X 10.6의 Radeon HD 5870에서는 오차가 `0.0000274425` 단위(약 15비트 유효 해상도)이며 프레임 속도는 `8175 fps`입니다.
- 최신 드라이버와 NVidia Geforce7800을 탑재한 WindowsXP 기반 Intel Pentium IV의 대표 결과: 오차는 `0.0000146741` 단위, 즉 68000분의 1 수준으로 15비트 DAC 디스플레이 장치에서도 완벽한 표시가 가능합니다. 프레임 속도는 초당 약 2344프레임입니다.
- OS/X의 Geforce 8800은 최대 오차 약 `0.0000207` 단위와 최대 프레임 속도 초당 `3029`프레임을 달성합니다.

성능과 정확도 결과는 그래픽 카드 모델, 그래픽 드라이버 버전, 그리고 운영체제에 따라 **반드시** 달라질 수 있습니다. 일관된 결과를 얻으려면 다른 장비에서 측정하기 전에 항상 먼저 확인하십시오! 다만 최신 그래픽 카드일수록 더 빠르고 더 정확하므로, 최신 세대 카드는 시각 연구에 "완벽에 가까운" 성능을 제공할 것입니다…

한 프레임에 많은 Gabor를 그려야 한다면 이 스크립트처럼 하지 말고, `DrawingSpeedTest.m` 등에서 시연하는 일괄 그리기 버전인 `Screen('DrawTextures', ...)`를 사용하십시오. 그러면 모든 Gabor의 사양(매개변수)을 하나의 행렬에 담아 단 한 번의 `Screen('DrawTextures');` 호출로 제출할 수 있어 훨씬 더 효율적이고 매우 빠릅니다!

---

- 원문 파일 경로: `Psychtoolbox/PsychDemos/ProceduralGaborDemo.m`
