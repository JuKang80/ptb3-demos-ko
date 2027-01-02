# CIEConeFundamentalsFieldSizeTest — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/CIEConeFundamentalsFieldSizeTest
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [CIEConeFundamentalsFieldSizeTest — 10도 초과 시야 크기 CIE 공식 거동 테스트](../../docs/PsychTests/CIEConeFundamentalsFieldSizeTest.md)

---

##### > Psychtoolbox > PsychTests

```matlab
CIEConeFundamentalsFieldSizeTest
```

CIE 표준에서 시야 크기(field size)에 의존하는 양들이 시야 크기에 따라 어떻게 변하는지, 특히 표준이 공식적으로 승인하는 상한선인 10도를 초과하는 시야 크기에서 어떻게 변하는지 살펴봅니다.

저자의 결론은 다음과 같습니다:

- 황반 색소(macular pigment)가 시야 크기가 커질수록 0으로 감소한다는 사실(아래 참고문헌 참조)을 알고 있고 CIE 지수 공식이 바로 이 성질을 가지므로, 10도를 초과하는 시야 크기에서 황반 색소 밀도(macular pigment density)에 CIE 공식을 사용하는 것은 타당합니다.
- 색소 광학 밀도(pigment optical density)에 대한 CIE 공식은 10도를 넘어 확장함에 따라 일정한 상수로 점근(asymptote)합니다. 실제 망막에서도 그러한지는 확신할 수 없습니다. 그러나 시야 크기가 더 커지더라도 이 공식을 사용하는 것은 단순히 10도 값을 그대로 사용하는 것과 같으므로 그보다 나쁠 것은 없습니다.
- 큰 시야 크기에 대한 등색 함수(CMFs) 추정치는 어느 정도 유보적으로 받아들여야 합니다. 시야 전체에 걸쳐 공간적 변이가 존재하므로 어떤 점 추정치(point estimate)든 어딘가에서는 오차가 있을 가능성이 큽니다. 범위 밖까지 공식을 확장해 얻은 CIE 공식은 평균 시야 특성에 대한 좋은 첫 번째 추정치이지만, 침묵 대치법(silent substitution)으로 멜라놉신(melanopsin)을 분리하려 할 때 의도치 않은 원추세포(cones) 자극의 영향 등을 고려할 때는 시야 내 변이뿐만 아니라 CIE 추정치 주변의 개인차도 함께 염두에 두는 것이 중요합니다. 특히 CIE 공식은 피험자에게 시야 중심을 최대한 무시하라고 지시하는 대시야 색 맞춤(large field color matches)을 포착하려 한다는 점에 유의하십시오. 역치 실험(threshold experiment)에서는 피험자에게 그렇게 지시하지 않을 수 있으며 어쨌든 실제로 그렇게 하기도 꽤 어렵습니다. 또한 고리형 자극(annular stimuli)을 사용한다면 추정치가 약간 어긋날 수 있으므로 고리형 자극으로부터 기본함수를 어떻게 추정할지 고민해 볼 필요가 있습니다. 아래의 Moreland와 Alexander 논문을 자세히 공부하면 이를 생각하는 데 도움이 될 것입니다.

### 참고문헌 (Refs):

- Moreland & Alexander (1997). *Effect of macular pigment on color matching with field sizes in the 1 deg to 10 deg range.* Doc. Opth. Proc. Ser., 59, 363–368.
  Moreland와 Alexander는 고리형 시야와 원형 시야에 대해 색 맞춤을 수행하고, 다양한 시야 크기의 색 맞춤에 해당하는 등가 황반 색소 밀도 공식을 개발했습니다. 이 색 맞춤에서 관찰자들은 중심의 맥스웰 반점(Maxwell's spot)을 무시하도록 지시받았다고 확신합니다. M&A는 관찰자들이 시야의 가장자리 근처를 보되 정확히 가장자리는 아닌 지점을 본다는 생각과 데이터가 일치한다고 말합니다. 이들의 데이터는 10도 시야 크기에 대한 것이며 추정치는 지수 함수로 적합되었습니다. M&A는 이 데이터를 Moreland & Bhatt (1984)의 황반 색소 밀도 측정치와 결합하여 10도까지의 색 맞춤 예측에 사용할 등가(균일 시야용) 황반 색소 밀도를 개발했습니다. 이 공식은 지수 감쇠 형태입니다. 이와 유사한 공식이 CIE 표준에 채택되었으며, 10도 및 2도 CMF와 색 맞춤 데이터가 일관되도록 일부 조정되었을 수 있습니다. 저자는 그 기저 계산을 깊이 검토하지는 않았습니다.
- Moreland, J.D. and Bhatt, P. (1984). *Retinal distribution of macular pigment.* In: Verriest, G. (ed.), Colour Vision Deficiencies VII. Doc. Ophthalmol. Proc. Ser. 39: 127–132. W. Junk, The Hague.
  (저자 기억으로) 18도까지의 시야 크기에 대한 색 맞춤 데이터를 사용하여 편심도(eccentricity)의 함수로서 황반 색소 밀도 추정치를 개발했습니다. 데이터의 핵심 특징은 밀도 추정치가 지수 함수적으로 감소하여 약 7도의 편심도(반지름)에서 0에 도달한다는 것입니다. 이 논문은 이전 추정치들도 검토하며, 그것들 역시 모두 감쇠하는 지수 함수 형태를 띱니다.
- Putnam and Bland (2014). *Macular pigment optical density spatial distribution measured in a subject with oculocutaneous albinism.* Journal of Optometry, 7, 241–245.

관련 항목: `ComputeCIEConeFundamentals`, `CIEConeFundamentalsTest`.

### 변경 이력 (History)

- `5/25/16 dhb`: 작성.
- `6/1/16 dhb`: 다듬어서 PTB 배포판에 추가.

---

- 원문 파일 경로: `Psychtoolbox/PsychTests/CIEConeFundamentalsFieldSizeTest.m`
