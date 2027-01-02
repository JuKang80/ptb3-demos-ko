# ImageMixingTutorial — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/ImageMixingTutorial
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [ImageMixingTutorial — 알파 마스크로 두 이미지 섞기 튜토리얼](../../docs/PsychDemos/ImageMixingTutorial.md)

---

##### > Psychtoolbox > PsychDemos > PsychTutorials

```matlab
ImageMixingTutorial([mode=1][, ms=200][, myimgfile])
```

`ImageMixingTutorial`은 Alpha 블렌딩(alpha blending), 오프스크린 윈도우(offscreen windows), 그리고 몇 가지 기본 이미지 처리 셰이더를 조합하여 "혼합 가중치 마스크(mix weight mask, 즉 Alpha 마스크)"를 사용해 두 이미지를 섞는 방법을 보여 줍니다. 여기서 마스크 자체는 `DrawTexture`, 셰이더가 적용된 `DrawTexture`, `FillRect` 같은 `Screen()` 그리기 명령을 통해 동적으로 갱신됩니다. 이를 통해 흥미로운 새로운 시선 연동 디스플레이(gaze contingent displays)나 동적으로 변하는 양안 경합(binocular rivalry) 자극을 만들 수 있습니다.

### 기본 동작 원리 (The basic working principle)

- 픽셀별 혼합 가중치를 담은 Alpha 블렌드 마스크를 저장하는 오프스크린 윈도우(코드에서는 `masktex`)를 생성합니다.
- 이 오프스크린 윈도우는 혼합 가중치를 *휘도(luminance)* 채널에 저장합니다(기술적인 이유로 빨강(red) 채널과 동일합니다). 이렇게 하면 회색조 "휘도" 값(`luminance == red == green == blue`)이 "혼합 가중치"를 직접 인코딩하게 됩니다. 이 데모에서는 정규화된 0–1 색상 범위(`PsychDefaultSetup(2)`)를 사용하므로, 0–1 사이의 회색조 값(즉, 검정에서 흰색까지)이 0–1 사이의 혼합 가중치에 그대로 대응됩니다. 덕분에 Alpha 블렌딩에 대한 깊은 지식이나 고민 없이도 평소처럼 표준 `Screen()` 2D 그리기 명령을 사용하여 혼합 가중치 마스크를 회색조 이미지로 오프스크린 윈도우에 그릴 수 있습니다. 모든 그리기 명령을 활용해 오프스크린 윈도우의 회색조 이미지를 빠르고 동적으로 갱신하거나 다시 그려 동적으로 변화하는 혼합 가중치 마스크를 만들 수 있습니다.
- 셰이더를 사용하여 오프스크린 윈도우의 회색조 이미지를 Alpha 마스크로 변환하고, 그 Alpha 마스크를 온스크린 윈도우의 프레임버퍼에 그립니다. 이로써 온스크린 윈도우의 Alpha 채널이 실제 자극 이미지를 혼합하기 위한 원하는 혼합 가중치 마스크로 설정됩니다.
- Alpha 블렌딩을 사용해 두 대상 자극 이미지를 그리며, 2단계에서 동적으로 생성한 회색조 가중치 마스크로부터 3단계에서 만들어진 Alpha 채널에 따라 두 이미지를 섞습니다.
- 최종 혼합 자극(예: 양안 경합 자극)을 피험자에게 표시하고, 이를 반복하면서 2단계로 돌아갑니다.

이 데모는 이러한 Alpha 혼합 가중치를 더 자연스럽게 표현하기 위해 0–1 범위의 정규화된 색상 범위를 사용하는 방법을 보여 줍니다. 또한 `'WeightedColorComponentSum'` 셰이더를 사용하여 최대 4개의 마스크를 하나의 가중치 마스크로 모핑(morph)하는 방법과, 대안적 용도로 윈도우의 빨강 채널(회색조 이미지에서 휘도/회색조 채널과 동일) 내용을 Alpha 채널로 옮겨 위 3단계를 구현하는 방법을 보여 줍니다. 아울러 별도의 오프스크린 윈도우와 Alpha 블렌딩을 비전형적인 방식으로 조합하여, 혼합 가중치 마스크를 생성·갱신하는 과정과 그 마스크를 한 쌍의 자극 이미지에 실제로 적용하는 과정을 논리적으로 분리할 수 있게 합니다.

단순한 시선 연동 디스플레이나 양안 경합 자극에는 이러한 접근 방식이 꼭 필요하지 않습니다(더 간단한 접근법은 `GazeContingentDemo`, `GazeContingentTutorial`, `BubbleDemo` 참조). 하지만 복잡한 혼합 마스크나 동적으로 갱신되는 복잡한 혼합 마스크가 필요한 자극에서는 이 방식이 구현 복잡도를 낮추고 자극 구현자가 직관적으로 이해하기 쉬우며, 코딩 오류나 Alpha 블렌딩의 부작용으로 인한 혼란 가능성을 줄여 주므로 매우 유용합니다.

이 튜토리얼에서는 키보드의 여러 키를 눌러 이 접근법에 포함된 다양한 처리 단계 사이를 전환하며 효과를 "실시간으로" 확인할 수 있고, 마우스 커서를 붓(paint brush)처럼 사용해 동적 마스크를 직접 그릴 수도 있습니다. 또한 절차적 셰이더, 텍스처 애니메이션, 기타 `Screen` 그리기 기본 도형(primitives)이 자동으로 실행되는 모습도 보여 줍니다.

이 튜토리얼은 잠재적 활용 범위가 매우 강력하지만, 특정 실험 패러다임에 맞추려면 상당한 맞춤화 작업과 코드를 꼼꼼하게 읽는 과정이 필요합니다. 이 기법의 훨씬 더 간단한 데모와 응용 사례는 Natalia Zaretskaya가 작성·기여한 `SimpleImageMixingDemo.m`을 확인해 보십시오.

---

- 원문 파일 경로: `Psychtoolbox/PsychDemos/PsychTutorials/ImageMixingTutorial.m`
