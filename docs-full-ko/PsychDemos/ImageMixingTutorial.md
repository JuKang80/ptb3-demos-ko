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

`ImageMixingTutorial`은 알파 블렌딩(alpha blending), 오프스크린 창(offscreen windows), 그리고 몇 가지 기본 영상 처리 셰이더(image processing shaders)를 조합해 두 이미지를 함께 섞는 방법을 보여 줍니다. 이때 `DrawTexture`, 셰이더를 동반한 `DrawTexture`, `FillRect` 같은 `Screen()` 그리기 명령으로 동적으로 갱신되는 "혼합 가중치 마스크(mix weight mask, 즉 알파 마스크)"를 사용합니다. 이를 통해 흥미로운 새로운 시선 연동 디스플레이(gaze contingent displays)나 동적으로 변하는 양안 경합(binocular rivalry) 자극을 구현할 수 있습니다.

### 기본 동작 원리 (The basic working principle)

1. 픽셀별 혼합 가중치(mixing weights)가 담긴 알파 블렌드 마스크를 저장할 오프스크린 창을 생성합니다(코드의 `masktex`).
2. 이 오프스크린 창은 혼합 가중치를 **휘도(luminance)** 채널에 저장합니다(기술적 이유로 빨강 채널과 동일합니다). 이렇게 하면 회색조 "휘도" 값(`luminance == red == green == blue`)이 곧바로 "혼합 가중치"를 인코딩하게 됩니다. 이 데모에서는 `0`에서 `1` 사이의 정규화된 색 범위(`PsychDefaultSetup(2)`)를 사용하므로, `0`에서 `1`까지의 회색조 값(검정에서 흰색)이 그대로 `0`에서 `1`까지의 혼합 가중치에 대응합니다. 덕분에 알파 블렌딩에 대한 깊은 지식이나 고민 없이도 표준 `Screen()` 2D 그리기 명령을 평소처럼 사용해 혼합 가중치 마스크를 회색조 이미지로 오프스크린 창에 그릴 수 있습니다. 모든 그리기 명령을 활용해 오프스크린 창의 회색조 이미지를 빠르고 동적으로 갱신하거나 다시 그려 동적으로 변하는 혼합 가중치 마스크를 만들 수 있습니다.
3. 셰이더를 사용해 오프스크린 창의 회색조 이미지를 알파 마스크로 변환하고, 그 알파 마스크를 화면 창(onscreen window)의 프레임버퍼에 그립니다. 이로써 실제 자극 이미지를 섞기 위해 원하는 혼합 가중치 마스크가 화면 창의 알파 채널에 설정됩니다.
4. 알파 블렌딩을 사용해 두 대상 자극 이미지를 그리며, 2단계에서 동적으로 생성한 회색조 가중치 마스크로부터 3단계에서 만든 알파 채널에 따라 두 이미지를 섞습니다.
5. 최종 혼합 자극(예: 양안 경합 자극)을 피험자에게 제시한 뒤, 2단계로 돌아가 이 과정을 반복합니다.

이 데모는 이러한 알파 혼합 가중치를 더 자연스럽게 표현하기 위해 `0`에서 `1` 사이의 정규화된 색 범위를 사용하는 방법을 보여 줍니다. 또한 `WeightedColorComponentSum` 셰이더를 사용해 최대 4개의 마스크를 하나의 가중치 마스크로 모핑(morph)하는 방법과, 그 대안 용도로 창의 빨강 채널(회색조 이미지에서는 휘도/회색조 채널과 동일) 내용을 알파 채널로 옮겨 위 3단계를 구현하는 방법도 보여 줍니다. 아울러 혼합 가중치 마스크를 생성·갱신하는 과정과 그 마스크를 한 쌍의 자극 이미지에 실제 적용하는 과정을 논리적으로 분리하기 위해 알파 블렌딩과 별도의 오프스크린 창을 색다른 방식으로 결합합니다.

단순한 시선 연동 디스플레이나 양안 경합 자극이라면 이 방식이 꼭 필요하지는 않습니다(더 간단한 접근법은 `GazeContingentDemo`, `GazeContingentTutorial`, `BubbleDemo` 참고). 이 방식은 복잡한 혼합 마스크나 동적으로 갱신되는 복잡한 혼합 마스크가 필요한 자극에 유리합니다. 구현 복잡도를 낮추고 자극 구현자에게 더 자연스럽고 직관적인 구조를 제공해, 알파 블렌딩의 부작용으로 인한 코딩 오류나 혼란 가능성을 줄여 주기 때문입니다.

이 튜토리얼에서는 키보드의 여러 키를 눌러 이 접근법에 포함된 각 처리 단계를 전환하며 그 효과를 실시간("live")으로 확인할 수 있고, 마우스 커서를 붓(paint brush)처럼 사용해 동적 마스크를 직접 그려 볼 수도 있습니다. 또한 절차적 셰이더, 텍스처 애니메이션, 기타 `Screen` 그리기 기본 도형들이 자동으로 실행되는 모습도 함께 보여 줍니다.

이 튜토리얼은 활용 잠재력이 매우 크지만, 특정 실험 패러다임에 적용하려면 상당한 수준의 맞춤 수정과 코드에 대한 꼼꼼한 숙독이 필요합니다.

이 기법을 훨씬 더 간단하게 적용한 데모는 Natalia Zaretskaya가 작성·기여한 `SimpleImageMixingDemo.m`을 참고하십시오.

---

- 원문 파일 경로: `Psychtoolbox/PsychDemos/PsychTutorials/ImageMixingTutorial.m`
