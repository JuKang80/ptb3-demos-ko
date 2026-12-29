# Screen('OpenProxy') — 이미징 파이프라인용 프록시 객체 생성

> 📘 원문 번역본: [Screen('OpenProxy') — 원문 충실 번역](../../docs-full-ko/Screen/OpenProxy.md)

자체 이미지 데이터 없이 영상 처리 파이프라인용 사용자 정의 훅 체인(hook chain)과 설정만 담는 프록시 객체(`proxyPtr`)를 생성합니다.

## 자주 쓰는 예시

```matlab
filterProxy = Screen('OpenProxy', window);
Screen('HookFunction', filterProxy, 'AppendShader', 'UserDefinedBlit', 'CustomPass', shaderId);
processedTexture = Screen('TransformTexture', sourceTexture, filterProxy);
Screen('Close', filterProxy);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `windowPtr` | 이미지 처리를 수행할 부모 온스크린 창 핸들 | 생략 불가 |
| `imagingmode` | 이미지 처리의 경계 조건을 정의하는 이미징 파이프라인 플래그 | 기본 설정 |

반환값 `proxyPtr`은 `Screen('HookFunction')`과 `Screen('TransformTexture')`에 전달해 사용하는 프록시 객체 핸들입니다.

## 주의할 점

- 작업별로 별도 프록시 객체를 만들고 각 프록시에 다른 훅 체인을 붙여 두면, `Screen('TransformTexture')`에 프록시 핸들만 바꿔 전달해 영상 처리 파이프라인을 동적으로 전환할 수 있습니다.
- 사용이 끝난 프록시 객체는 일반 창·텍스처와 마찬가지로 `Screen('Close', proxyPtr)` 또는 `Screen('CloseAll')`로 해제합니다(세부 플래그는 `help PsychGLImageProcessing` 참고).

---
<sub>출처: [psychtoolbox.org/docs/Screen-OpenProxy](https://psychtoolbox.org/docs/Screen-OpenProxy) · 확인: 2026-12-24 · 관련: [HookFunction](HookFunction.md), [TransformTexture](TransformTexture.md), [Close](Close.md)</sub>
