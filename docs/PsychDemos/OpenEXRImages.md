# OpenEXRImages — OpenEXR HDR 샘플 이미지 폴더

> 📘 원문 번역본: [OpenEXRImages — 원문 충실 번역](../../docs-full-ko/PsychDemos/OpenEXRImages.md)

OpenEXR(`.exr`) 형식으로 인코딩된 HDR 샘플 이미지 모음이 들어 있는 `PsychDemos` 하위 폴더 개요(`Contents.m`)입니다. 직접 호출하는 함수가 아니며, 수록 이미지는 `HDRRead()`로 불러와 `HDRViewer` 같은 HDR 데모 스크립트로 표시할 수 있습니다.

## 자주 쓰는 예시

```matlab
help OpenEXRImages;  % OpenEXR 샘플 이미지 폴더 안내와 라이선스 확인
HDRViewer;           % HDR 샘플 이미지를 화면에 표시하는 뷰어 데모 실행
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(함수 아님)* | `.exr` HDR 샘플 이미지가 들어 있는 폴더 개요(`Contents.m`)로 직접 호출하는 함수가 아님 | — |

## 주의할 점

- 샘플 이미지는 무료 배포 [OpenEXR 샘플 이미지 저장소](https://github.com/AcademySoftwareFoundation/openexr-images)에서 가져왔으며, 포맷 상세 정보는 [openexr.com](https://www.openexr.com)에서 확인할 수 있습니다.
- Industrial Light & Magic(Lucasfilm 부문, 2004) 및 기여자들의 BSD 계열 라이선스가 적용되므로 재배포 시 저작권 고지·조건·면책 조항을 유지해야 하며, 사전 서면 허가 없이 저작권자 이름을 보증·홍보에 사용할 수 없습니다.
- 파일 위치는 `Psychtoolbox/PsychDemos/OpenEXRImages/Contents.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/OpenEXRImages](https://psychtoolbox.org/docs/OpenEXRImages) · 확인: 2026-12-26 · 관련: [HDRViewer](HDRViewer.md), [SimpleHDRDemo](SimpleHDRDemo.md), [ReadHDRImage](../Screen/ReadHDRImage.md), [PsychHDR](../PsychGLImageProcessing/PsychHDR.md)</sub>
