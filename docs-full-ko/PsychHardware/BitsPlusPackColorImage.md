# BitsPlusPackColorImage — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/BitsPlusPackColorImage
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [BitsPlusPackColorImage — Bits++ Color++용 컬러 이미지 패킹](../../docs/PsychHardware/BitsPlusPackColorImage.md)

---

##### > Psychtoolbox > PsychHardware > BitsPlusToolbox

```matlab
[outImage,inImage] = BitsPlusPackColorImage(inImage,[SPACESCALE],[COLORSCALE])
```

이미지가 짝수 픽셀 경계에 표시되고 열 개수가 짝수라고 가정하여 Bits++용으로 이미지를 변환합니다.

`SPACESCALE == 1`(기본값)이면 이미지 크기를 조정합니다. 그렇지 않으면 크기 조정이 미리 수행되었다고 가정합니다.

`COLORSCALE == 1`(기본값)이면 입력이 `0`~`1` 범위라고 가정합니다. `COLORSCALE == 0`이면 입력이 `0`~`65535` 범위의 정수라고 가정합니다.

공간적 크기 조정(scaling in space)을 수행하는 경우 색상 스케일링(scaling in color)도 함께 수행해야 합니다. 그렇지 않으면 보간(interpolation) 과정에서 사전 스케일링된 색상의 가정(예: 정수 값)이 깨질 수 있습니다.

### 변경 이력

- 8/9/04 dhb: 최초 작성.
- 18/4/05 ejw: OSX 버전의 Psychtoolbox에서 동작하도록 변환.
- 26.2.07 mk: LSB 변환 버그 수정 — 모듈로(modulo) 연산 추가.
- 3/01/07 mk: MSB 변환 버그 수정 — `floor` 연산 추가.

---

- 원문 파일 경로: `Psychtoolbox/PsychHardware/BitsPlusToolbox/BitsPlusPackColorImage.m`
