# ProceduralNoiseDemo — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/ProceduralNoiseDemo
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [ProceduralNoiseDemo — 절차적 셰이더 노이즈 패치 그리기·벤치마크](../../docs/PsychDemos/ProceduralNoiseDemo.md)

---

##### > Psychtoolbox > PsychDemos

```matlab
ProceduralNoiseDemo([benchmark=0])
```

이 데모는 절차적 텍스처 매핑(procedural texture mapping)을 사용해 노이즈 패치를 빠르게 그리는 방법을 시연합니다. GLSL 셰이딩 언어와 정점·프래그먼트 셰이더(vertex- and fragment-shaders)를 지원하는 하드웨어에서만 동작합니다.

패치는 텍스처에 미리 인코딩되지 않고, 대신 그래픽 프로세서(GPU)에서 실행되는 작은 알고리즘인 절차적 텍스처 셰이더(procedural texture shader)로 계산됩니다. 이 방식은 매우 빠르고 효율적입니다! 패치의 모든 매개변수를 개별적으로 설정할 수 있습니다.

이 데모는 속도 벤치마크이자 정확도 검증(correctness test) 도구입니다. 선택적 `benchmark` 플래그를 `2`로 설정해 실행하면, 루프를 돌며 GPU에 패치를 반복해 그린 뒤 노이즈 패치를 다시 읽어 들여 전체 픽셀에 대한 히스토그램을 계산하므로 노이즈 분포가 기대한 대로인지 확인할 수 있습니다.

벤치마크 모드(플래그 `1`)에서는 패치를 가능한 한 빠르게 그려 시스템이 패치를 그릴 수 있는 최대 속도를 측정합니다.

기본 설정인 `benchmark == 0`에서는 깔끔하게 그려진 패치를 그냥 표시합니다.

성능과 정확도 결과는 그래픽 카드 모델, 그래픽 드라이버 버전, 그리고 운영체제에 따라 **반드시** 달라질 수 있습니다. 일관된 결과를 얻으려면 다른 장비에서 측정하기 전에 항상 먼저 확인하십시오! 다만 최신 그래픽 카드일수록 더 빠르고 더 정확하므로, 최신 세대 카드는 시각 연구에 "완벽에 가까운" 성능을 제공할 것입니다…

한 프레임에 많은 패치를 그려야 한다면 이 스크립트처럼 하지 말고, `DrawingSpeedTest.m` 등에서 시연하는 일괄 그리기 버전인 `Screen('DrawTextures', ...)`를 사용하십시오. 그러면 모든 패치의 사양(매개변수)을 하나의 행렬에 담아 단 한 번의 `Screen('DrawTextures');` 호출로 제출할 수 있어 훨씬 더 효율적이고 매우 빠릅니다!

---

- 원문 파일 경로: `Psychtoolbox/PsychDemos/ProceduralNoiseDemo.m`
