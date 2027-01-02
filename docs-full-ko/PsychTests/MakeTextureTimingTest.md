# MakeTextureTimingTest — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/MakeTextureTimingTest
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [MakeTextureTimingTest — Texture 생성·업로드·그리기 소요 시간 테스트](../../docs/PsychTests/MakeTextureTimingTest.md)

---

##### > Psychtoolbox > PsychTests

```matlab
MakeTextureTimingTest([screenid=max][,width=1024][,height=1024][,channels=4][,nSamples=100][,preload=1][,specialFlags=0][,precision=0]);
```

`'channels'`개 색상 채널(`1`=Luminance, `2`=Luminance+Alpha, `3`=RGB, `4`=RGBA)을 가진 특정 `'width'` × `'height'` 크기의 Texture 생성 타이밍을 테스트합니다. 또한 `'preload==1'`이면 Texture 업로드 속도를, `'preload==2'`이면 그리기 속도를 함께 측정합니다. Texture 생성에는 `'specialFlags'`를 사용하며, 특히 어떤 상황에서는 더 빠를 수 있는 평면형(planar) Texture 저장 방식을 사용하는 값 `4`가 흥미롭습니다. `'precision'`에 따라 Texture를 생성합니다(`0` = 8비트 정수, `-1` = 8비트 정수이되 `uint8` 입력 대신 `double()` 입력으로 생성, `1` = 16 bpc 부동소수점 또는 폴백으로 16비트 부호 있는 정수, `2` = 32 bpc 부동소수점). 평균 타이밍 계산에는 `'nSamples'`개의 샘플을 사용합니다.

모든 매개변수는 선택 사항입니다. 기본값은 `width × height = 1024 × 1024`, `channels = 4`(RGBA), `screenid = max id`, 100 샘플, 프리로드하되 그리지는 않음, 표준 저장 방식, 8비트 부호 없는 정수 입력으로 8비트 정수 정밀도 생성입니다. 평균 소요 시간을 표시합니다.

각 실행마다 `Screen('MakeTexture')`로 새 Texture를 생성한 뒤 해당 측면도 측정하기 위해 그래픽 카드에 프리로드하고, 다시 Texture를 삭제합니다. 이 테스트는 Texture 관리 시간에 대해 다소 "최악의 경우" 또는 상한(upper-bound) 수치를 제공합니다. 많은 경우 각종 내부 최적화 덕분에 비슷한 크기의 Texture 처리가 더 빠릅니다. 실제 환경마다 다를 수 있지만(Your mileage may vary), 적어도 대략적인 감은 잡을 수 있습니다.

관련 항목: `PsychTests`

---

- 원문 파일 경로: `Psychtoolbox/PsychTests/MakeTextureTimingTest.m`
