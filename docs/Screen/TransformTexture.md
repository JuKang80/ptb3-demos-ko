# Screen('TransformTexture') — 텍스처 영상 처리 변환 적용

> 📘 원문 번역본: [Screen('TransformTexture') — 원문 충실 번역](../../docs-full-ko/Screen/TransformTexture.md)

입력 텍스처 `sourceTexture`에 `transformProxyPtr`로 정의한 영상 처리 연산을 적용해 결과를 텍스처에 저장하고, 처리된 텍스처 핸들 `transtexid`를 반환합니다.

## 자주 쓰는 예시

```matlab
transformedTexture = Screen('TransformTexture', sourceTexture, transformProxy, [], []);
transformedTexture = Screen('TransformTexture', sourceTexture, transformProxy, [], transformedTexture);
transformedTexture = Screen('TransformTexture', sourceTexture, transformProxy, lookupTexture, [], kPsychAssumeTextureNormalized);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `sourceTexture` | 영상 처리를 적용할 기본 입력 텍스처 핸들 | 생략 불가 |
| `transformProxyPtr` | `'UserDefinedBlit'` 처리 훅 체인이 정의된 프록시 객체 핸들 | 생략 불가 |
| `sourceTexture2` | 함께 참조할 보조 입력 텍스처 핸들(예: LUT 또는 스테레오 두 번째 이미지) | 단일 입력 텍스처만 사용 |
| `targetTexture` | 결과를 기록할 기존 출력 텍스처 핸들 (`[]` 전달 시 최적 형식 자동 선택) | 새 출력 텍스처 생성 |
| `specialFlags` | `kPsychAssumeTextureNormalized`(정규화·정립 텍스처 가정으로 가속) 또는 `2`(고정밀 그리기용 텍스처 생성) | 기본 처리 모드 사용 |

## 주의할 점

- 반복적으로 영상 처리를 수행할 때는 첫 호출에서 `targetTexture`에 `[]`를 넘겨 최적 형식의 텍스처를 생성한 뒤, 반환된 `transtexid`를 다음 호출의 `targetTexture`로 재활용하면 가장 효율적입니다.
- `targetTexture`를 직접 생성해 전달해야 한다면 `Screen('MakeTexture')`보다 `Screen('OpenOffscreenWindow')`로 만든 핸들이 약간 더 효율적입니다.
- `kPsychAssumeTextureNormalized`는 실제로 정규화되지 않은 텍스처에 비등방성(non-isotropic) 연산을 적용하면 잘못된 결과를 만들므로 주의합니다(세부 사용법은 `help PsychGLImageProcessing` 참고).

---
<sub>출처: [psychtoolbox.org/docs/Screen-TransformTexture](https://psychtoolbox.org/docs/Screen-TransformTexture) · 확인: 2026-12-24 · 관련: [OpenOffscreenWindow](OpenOffscreenWindow.md), [MakeTexture](MakeTexture.md), [OpenProxy](OpenProxy.md), [HookFunction](HookFunction.md)</sub>
