# Screen('TransformTexture') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Screen-TransformTexture
> 확인 날짜: 2026-12-30
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Screen('TransformTexture') — 텍스처 영상 처리 변환 적용](../../docs/Screen/TransformTexture.md)

---

##### Psychtoolbox > Screen.{mex*} 하위 함수

```matlab
transtexid = Screen('TransformTexture', sourceTexture, transformProxyPtr [, sourceTexture2][, targetTexture] [, specialFlags]);
```

`'sourceTexture'` Texture에 영상 처리 연산을 적용하고, 처리된 결과를 `'targetTexture'`가 제공된 경우 해당 Texture에 저장하며, `'targetTexture'`가 제공되지 않은 경우 새 Texture에 저장합니다. 선택적 인자인 `'sourceTexture2'`가 제공되면 그 안의 데이터도 함께 사용합니다. 예를 들어 룩업 테이블(lookup table)이나 스테레오(stereo) 처리용 두 번째 이미지로 활용할 수 있습니다. 처리된 Texture를 가리키는 핸들 `'transtexid'`를 반환합니다.

`'targetTexture'`가 제공되었고 사용하기에 적합하다면 반환되는 `'transtexid'`는 `'targetTexture'`와 동일합니다. 반복적인 처리에서 최대 효율을 얻으려면 이전 `Screen('TransformTexture')` 호출에서 반환된 `'transtexid'`를 다음 호출의 `'targetTexture'`로 다시 전달하여 동일한 컨테이너를 재사용하는 것이 좋습니다. 최초 호출 시에는 `'targetTexture'`에 빈 배열 `[]`을 전달하여 함수가 최적의 형식을 자동으로 선택하도록 맡길 수 있습니다. 직접 생성한 `'targetTexture'`를 전달하려면 `Screen('MakeTexture')`로 만든 핸들보다 `Screen('OpenOffscreenWindow')`로 만든 핸들을 사용하는 것이 약간 더 효율적입니다.

수행할 영상 처리 연산은 프록시 객체 `'transformProxyPtr'`의 `'UserDefinedBlit'` 처리 훅 체인(processing hook chain)에 정의됩니다.

`'specialFlags'`는 이 함수의 동작을 변경하기 위한 선택적 플래그입니다:

- `kPsychAssumeTextureNormalized`: 원본 Texture(들)가 이미 정규화된 정방향(upright) 상태라고 가정합니다. 처리 속도를 높일 수 있지만, Texture가 정규화되지 않았고 영상 처리 연산이 비등방성(non-isotropic)인 경우 잘못된 결과가 나올 수 있으므로 주의해서 사용해야 합니다.
- `specialFlags == 2`: 결과 `'transtexid'` Texture를 고정밀(high-precision) 그리기용으로 생성하거나 설정하도록 요청합니다. 자세한 설명은 `Screen('MakeTexture')`의 동일 설정을 참고하세요.

이 함수의 사용법에 대한 자세한 내용은 `'help PsychGLImageProcessing'`을 참고하세요.

### 관련 항목 (See also)

원문 기준 별도 관련 항목이 없습니다.
