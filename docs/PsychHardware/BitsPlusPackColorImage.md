# BitsPlusPackColorImage — Bits++용 컬러 이미지 변환

- 원문: https://psychtoolbox.org/docs/BitsPlusPackColorImage
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성

```matlab
[outImage, inImage] = BitsPlusPackColorImage(inImage, [SPACESCALE], [COLORSCALE])
```

Bits++용으로 이미지를 변환해요. 짝수 픽셀 경계에 표시되고 열 수가 짝수라고 가정해요. `SPACESCALE == 1`(기본값)이면 이미지 크기를 조정하고, 아니면 크기 조정이 미리 끝났다고 가정해요. `COLORSCALE == 1`(기본값)이면 입력 범위를 0-1로, `COLORSCALE == 0`이면 입력 범위를 0-65535이고 정수라고 가정해요. 공간에서 크기 조정을 하면 색에서도 크기 조정을 해야 해요. 그렇지 않으면 보간이 미리 조정된 색의 가정(예: 정수 값)을 어길 수 있어요.

이력으로는 8/9/04 작성, 18/4/05 OSX 버전 변환, 26.2.07 LSB 변환 modulo 추가, 3/01/07 MSB 변환 floor 추가가 적혀 있어요.
[역주] 원문 호출 구문은 `BitsPlusPackColorImage(inImage,[SPACESCALE],[COLORSCALE]))`로 닫는 괄호가 하나 더 있어요. 또 "assuming it will displayed"는 will be displayed의 be 누락으로 보여요.
