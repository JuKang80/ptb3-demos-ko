# SetSourceAlpha — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/SetSourceAlpha
> 확인 날짜: 2027-01-01
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [SetSourceAlpha — 소스 블렌딩 팩터에 맞춰 알파 값 자동 삽입](../../docs/PsychAlphaBlending/SetSourceAlpha.md)

---

##### > Psychtoolbox > PsychAlphaBlending

```matlab
[newSourceMat, newDestinationMat] = SetSourceAlpha(SourceFactorStr, alpha, sourceImage, destinationImage)
```

지정한 알파 블렌딩 팩터 `sourceFactorStr`이 주어졌을 때, 해당 `sourceFactorStr`로 알파 블렌딩을 수행할 시 `alpha`가 대상 알파(destination alpha)로 선택되도록 소스 이미지 또는 대상 이미지에 `alpha`를 삽입합니다.

대상 팩터 문자열과 소스 팩터 문자열의 일부 조합에서는 `SetSourceAlpha`가 뒤이어 호출되는 `SetDestinationAlpha`의 효과를 무효화하거나, 앞서 호출된 `SetDestinationAlpha`에 의해 무효화될 수 있습니다. 이는 대상 팩터 문자열과 소스 팩터 문자열이 모두 동일한 알파 값 저장 위치를 지정하면서도 서로 다른 알파 값을 저장할 때 발생합니다. 예를 들어 소스 알파와 대상 알파가 모두 소스 알파 평면(`GL_SRC_ALPHA`)에서 가져오는 경우, 소스 알파를 `0`으로 설정하면 대상 알파 역시 `0`으로 바뀝니다. 소스 표면과 대상 표면이 알파 값을 저장하기 위해 소스 표면의 알파 평면을 공유하게 되기 때문입니다.

`SetAlphaDestination`은 OpenGL 알파 블렌딩 정밀도를 테스트하는 데 도움이 됩니다.

---

### 관련 항목 (See also)

`PsychAlphaBlending`

- 원문 파일 경로: `Psychtoolbox/PsychAlphaBlending/SetSourceAlpha.m`
