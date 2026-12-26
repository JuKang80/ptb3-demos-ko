# BitsPlusSetClut — Bits++ CLUT 설정

- 원문: https://psychtoolbox.org/docs/BitsPlusSetClut
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성

```matlab
BitsPlusSetClut(windowPtr, clutOrTexturePtr, [rect], [doFlip])
```

이 루틴을 쓰기 전에 Bits++ 박스가 프레임버퍼 로드 모드에 있어야 해요. `clutOrTexturePtr`는 [0, 2^16-1] 범위의 256x3 행렬이거나, `BitsPlusPlusClut2Texture`가 만든 텍스처예요. `rect`는 매직 코드가 쓰일 위치를 정하는 rect이고, 일반적인 응용에서는 비워 두면 돼요. MOGL로 투영 행렬을 바꾸는 프로그램에서는 매직 코드를 보기 좋은 위치에 그리도록 바꿀 수 있어요. `doFlip`이 1이면 함수 끝에서 Flip을 호출하고, 기본값은 1이에요.
[역주] `BitsPlusPlusClut2Texture` 단독 공식 페이지는 404라(2026-12-24 확인) 그 함수 자체의 설명은 미확인이에요.
