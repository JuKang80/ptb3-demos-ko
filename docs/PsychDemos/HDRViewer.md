# HDRViewer — HDR 이미지 뷰어

> 📘 원문 번역본: [HDRViewer — 원문 충실 번역](../../docs-full-ko/PsychDemos/HDRViewer.md)

호환되는 HDR 디스플레이에서 고동적범위(HDR) 이미지를 불러와 확인하는 뷰어 데모입니다. 폴더 내 이미지를 차례로 넘겨 보며 강도 조절, 영역 확대, 커서 위치의 RGB 니트(nits) 측정까지 지원합니다.

## 자주 쓰는 예시

```matlab
HDRViewer;                              % 번들된 기본 HDR 샘플 이미지 보기
HDRViewer('myimages*.hdr', 1, 0, 1.0);  % .hdr 파일 패턴을 16비트 fp16 출력으로 열기
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `imfilepattern` | 불러올 HDR 이미지 파일명 검색 패턴(예: `'myimages*.hdr'`). 비우면 번들 샘플을 사용하며 MPI for Informatics 샘플 다운로드 안내 표시 | 번들 샘플 사용 |
| `highprecision` | `0`은 HDR-10 기본 10 bpc 고정소수점, `1`은 16비트 부동소수점(`fp16`), `2`는 16 bpc 고정소수점 프레임버퍼 요청(2025년 초 하드웨어 기준 최대 12 bpc, 다수 OS·드라이버·GPU에서 실패) | `0` |
| `windowed` | `1`이면 MS-Windows에서 비전체화면 창 모드 HDR 테스트(Linux 미지원, Windows-10 및 GPU 드라이버 제한으로 동작 불안정 가능) | `0` |
| `scalefactor` | 프레임버퍼에 그릴 때 이미지 색 강도 값에 곱하는 스케일 배율 | 자동 휴리스틱 선택 |
| `gpudebug` | `1`이면 Vulkan 드라이버 디버깅용 저수준 정보를 콘솔에 출력(성능 저하 발생) | `0` |

## 주의할 점

- Radiance(`.hdr`)는 고정 계수 179와 BT-709 계열 색 영역을 가정하고, OpenEXR 등은 메타데이터(`sampleToNits`, `ColorGamut`)가 없을 때 BT-709·단위 변환을 가정합니다. 정밀 연구용 이미지에는 올바른 색 영역과 단위 변환 메타정보를 직접 인코딩해야 합니다.
- 조작 키는 `Space`(다음 이미지), `위/아래 화살표`(강도 스케일링), `q`(부동소수점 HDR↔8비트 양자화 전환), `Esc`(종료)이며, 마우스 왼쪽 드래그로 영역 확대·클릭으로 전체 보기를 초기화합니다.
- HDR 시스템 요구 사항은 `PsychHDR`, 이미지 형식 제약은 `HDRRead`, 기본 사용법은 `SimpleHDRDemo`를 참고합니다. 파일 위치는 `Psychtoolbox/PsychDemos/HDRViewer.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/HDRViewer](https://psychtoolbox.org/docs/HDRViewer) · 확인: 2026-12-26 · 관련: [SimpleHDRDemo](SimpleHDRDemo.md), [PsychHDR](../PsychGLImageProcessing/PsychHDR.md)</sub>
