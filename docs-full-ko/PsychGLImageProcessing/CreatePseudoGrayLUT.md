# CreatePseudoGrayLUT — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/CreatePseudoGrayLUT
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [CreatePseudoGrayLUT — PseudoGray(비트 스틸링) 고휘도 해상도용 LUT 생성](../../docs/PsychGLImageProcessing/CreatePseudoGrayLUT.md)

---

##### > Psychtoolbox > PsychGLImageProcessing

```matlab
[lut, numuniquelevels] = CreatePseudoGrayLUT(nativeBpc)
```

Psychtoolbox 이미징 파이프라인의 범용 LUT 기반 휘도 출력 포매터(generic LUT based luminance output formatter)에 적합한 3행 × `2^(nativeBpc + 4)`열 크기의 RGB16 `uint16` 색상 룩업 테이블 `lut`를 생성해 반환합니다. 이 함수는 `PsychImaging()`의 도우미 함수이며, 보통 사용자 코드에서 직접 호출하지 않습니다.

이 설정을 사용하면 표준 그래픽 카드의 표준 채널당 8비트(8 bpc) RGB 프레임버퍼에서 약 1,786단계의 지각 휘도(perceived luminance)를 가진 휘도 이미지를 출력할 수 있도록 파이프라인이 구성됩니다. 10 bpc 또는 12 bpc 프레임버퍼에서는 더 많은 단계도 지원합니다.

일반적으로 최적의 조건에서 적합하고 잘 보정된 디스플레이를 사용하면, 프레임버퍼와 디스플레이 장치의 기본 출력 정밀도 위에 최대 2.8비트의 휘도 정밀도 향상이 가능합니다. 다만 이 효과는 특히 더 높은 비트 깊이 모드에서는 아직 검증되지 않았습니다.

### 사용법 (Usage)

스크립트 시작 부분에서 표준 호출인

```matlab
win = Screen('OpenWindow', screenid, ...);
```

대신 다음 명령들을 사용합니다:

```matlab
PsychImaging('PrepareConfiguration');
PsychImaging('AddTask', 'General', 'EnablePseudoGrayOutput');
win = PsychImaging('OpenWindow', screenid, ...);
```

### 추가 설명 (Further explanation)

8비트 디스플레이에서 10.7비트(`log2(1786)`)의 휘도를 표현하는 이 기법은 "Pseudo Gray" 또는 "Bit-Stealing"이라고 부릅니다. 서로 다른 색상 채널에 미세한 변화값(delta)을 더해 각 픽셀의 RGB 색상 벡터를 "순수 휘도(pure luminance)" 축에서 살짝 기울입니다. 이 미세한 기울임이 모니터 적색·녹색·청색 형광체(phosphor)의 서로 다른 발광 특성과 세 색상에 대한 인간 눈의 서로 다른 민감도와 결합해 추가 휘도 단계의 지각(또는 착시)을 만들어 냅니다. 여기까지가 이론입니다. 실제로 이 기법이 작동하려면 잘 보정되고 감마 보정(gamma corrected)된 컬러 모니터가 필요하며, 자극에 약간의 미세한 색 아티팩트가 생길 수 있습니다.

어쨌든 이 방식은 고비트 깊이 휘도 출력을 위한 "저비용 대안(poor man's solution)"으로, 주로 시연과 데모 목적을 위해 제공됩니다. 잘 제어된 고품질·고해상도 휘도 출력이 필요하다면 비디오 감쇠기(video attenuators), VideoSwitcher, CRS Bits++ 박스, AMD/ATI 10비트 프레임버퍼 드라이버 등 다양한 고정밀 디스플레이 장치용 드라이버를 확인하는 것이 좋습니다. 개요와 사용법은 `help PsychImaging`을 참고합니다.

여기서 사용된 LUT 인코딩은 전적으로 Richard W. Franzen의 다음 웹페이지에 설명된 알고리즘을 기반으로 합니다:

`http://r0k.us/graphics/pseudoGrey.html`

이 웹페이지는 여러 독립적인 저자들이 이 원리를 설명해 왔으므로 이러한 유형의 알고리즘에 대한 다양한 출처를 인용하고 있습니다. 또한 다음의 "Bit stealing" 기법 논문도 참고 문헌으로 제시되어 있습니다:

- Tyler C.W., Chan H., Liu L., McBride B. & Kontsevich L.L. (1992), "Bit-stealing: How to get 1786 or more grey levels from an 8-bit color monitor", *Proc. SPIE* #1666, pp. 351–364.

다만 원저자는 해당 논문을 직접 읽어 보지 않았으므로 정확히 동일한 절차를 제안하는지는 알 수 없으며, 해당 논문을 읽은 독자들로부터 "기본적으로 동일하다"는 이야기를 들었습니다.

---

- 원문 파일 경로: `Psychtoolbox/PsychGLImageProcessing/CreatePseudoGrayLUT.m`
