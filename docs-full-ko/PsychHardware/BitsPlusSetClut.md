# BitsPlusSetClut — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/BitsPlusSetClut
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [BitsPlusSetClut — Bits++ 하드웨어 CLUT 업로드](../../docs/PsychHardware/BitsPlusSetClut.md)

---

##### > Psychtoolbox > PsychHardware > BitsPlusToolbox

```matlab
BitsPlusSetClut(windowPtr, clutOrTexturePtr, [rect], [doFlip])
```

이 루틴을 사용하기 전에 Bits++ 장치가 프레임버퍼 로드 모드(framebuffer load mode)로 설정되어 있어야 합니다.

`'clutOrTexturePtr'`은 `[0, 2^16-1]` 범위의 `256x3` 행렬이거나 `BitsPlusPlusClut2Texture`로 생성된 Texture여야 합니다.

`'rect'`는 매직 코드(magic code)가 그려질 위치를 지정하는 사각형 영역을 정의할 수 있게 해 줍니다. 일반적인 응용 프로그램에서는 비워 두어야 합니다. 하지만 MOGL을 통해 투영 행렬(projection matrix)을 수정하는 프로그램에서는 매직 코드를 시각적으로 더 자연스러운 위치에 그리기 위해 이 값을 변경할 필요가 있습니다.

`'doFlip'`을 `1`로 설정하면 `BitsPlusSetClut`이 함수 끝에서 `Flip`을 호출합니다. 기본값은 `1`입니다.

---

- 원문 파일 경로: `Psychtoolbox/PsychHardware/BitsPlusToolbox/BitsPlusSetClut.m`
