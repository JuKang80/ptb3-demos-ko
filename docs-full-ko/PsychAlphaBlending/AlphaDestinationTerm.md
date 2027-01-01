# AlphaDestinationTerm — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/AlphaDestinationTerm
> 확인 날짜: 2027-01-01
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [AlphaDestinationTerm — 알파 블렌딩의 대상(destination) 항 계산](../../docs/PsychAlphaBlending/AlphaDestinationTerm.md)

---

##### > Psychtoolbox > PsychAlphaBlending

```matlab
newDestinationMat = AlphaDestinationTerm(destinationFactorStr, sourceMatrix, destinationMatrix)
```

`AlphaDestinationTerm`은 OpenGL 알파 블렌딩에서 알파 팩터를 대상(destination) 이미지에 곱하는 단계를 시뮬레이션합니다.

`'GL_ZERO'`와 같은 OpenGL 소스 팩터 규칙을 이미지 행렬 `'destinationMat'`에 적용하여, `destinationMat`과 문자열 `'sourceFactor'`로 선택된 알파 팩터의 원소별 곱(dot product)을 반환합니다.

대상 팩터 문자열이 소스 이미지에서 알파 값을 선택할 수 있으므로 소스 이미지 행렬 `'sourceMat'`이 필요합니다.

`AlphaDestinationTerm`은 배정밀도(64비트) 부동소수점 연산으로 계산하는 반면, 이 함수가 시뮬레이션하는 OpenGL 렌더러의 정밀도는 명시되어 있지 않습니다. 다만 OpenGL은 알파 값 `0`과 `1`(`Screen`을 통해서는 `255`)에 대해서는 완벽한 정밀도를 보장합니다. `AlphaDestinationTerm`을 OpenGL 렌더러와 비교해 보면 알파 곱셈이 최대 1비트의 정밀도를 버린다는 것을 알 수 있습니다.

---

### 관련 항목 (See also)

`AlphaSourceTerm`, `PsychAlphaBlending`

- 원문 파일 경로: `Psychtoolbox/PsychAlphaBlending/AlphaDestinationTerm.m`
