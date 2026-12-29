# Screen('PreloadTextures') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Screen-PreloadTextures
> 확인 날짜: 2026-12-29
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Screen('PreloadTextures') — 텍스처를 VRAM에 미리 올리기](../../docs/Screen/PreloadTextures.md)

---

##### Psychtoolbox > Screen.{mex*} 하위 함수

```matlab
[resident [texidresident]] = Screen('PreloadTextures', windowPtr [, texids]);
```

빠른 그리기를 돕기 위해 텍스처를 VRAM에 미리 로드(preload)하려고 시도합니다. 이 메서드는 시행(trial)이 시작되기 전에 텍스처를 그래픽 하드웨어의 로컬 고속 VRAM에 업로드하려고 시도하며, 업로드 지연을 없애 텍스처 그리기 시간을 단축할 수 있습니다.

`"windowPtr"`은 텍스처를 미리 로드할 대상 온스크린 창의 핸들입니다. `"texids"`는 VRAM에 미리 로드할 모든 텍스처의 텍스처 핸들을 담은 벡터입니다. 벡터를 전달하지 않으면 PTB는 모든 텍스처를 VRAM에 미리 로드하려고 시도합니다.

반환값 `'resident'`는 요청한 모든 텍스처를 미리 로드할 수 있었는지 여부를 알려주며, `1`은 완전한 성공을 의미합니다. `'texidresident'` 벡터는 각 텍스처별로 해당 텍스처를 미리 로드할 수 있었는지 여부를 알려줍니다. 그래픽 하드웨어에 사용 가능한 여유 VRAM 메모리가 부족하면 요청한 텍스처의 사전 로드에 실패할 수 있습니다.

### 관련 항목 (See also)

[MakeTexture](MakeTexture.md), [DrawTexture](DrawTexture.md), [GetMovieImage](GetMovieImage.md)
