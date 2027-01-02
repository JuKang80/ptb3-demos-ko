# HDRViewer — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/HDRViewer
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [HDRViewer — HDR 이미지 뷰어](../../docs/PsychDemos/HDRViewer.md)

---

##### > Psychtoolbox > PsychDemos

```matlab
HDRViewer([imfilepattern][, highprecision=0][, windowed=0][, scalefactor=autoselect][, gpudebug=0])
```

호환되는 HDR 디스플레이 환경에서 HDR(High Dynamic Range) 이미지를 불러와 표시합니다.

HDR 디스플레이의 시스템 요구 사항과 설정 안내는 `help PsychHDR`를 참조하십시오. 지원하는 HDR 이미지 파일 형식(즉, `HDRRead()`로 불러올 수 있는 형식)과 가능한 주의 사항은 `help HDRRead`를 참조하십시오.

이 뷰어를 사용하면 지정한 폴더에서 주어진 파일 이름 패턴과 일치하는 이미지 시퀀스를 차례로 넘겨 볼 수 있습니다. 또한 실시간으로 밝기 강도를 조절하고 이미지의 특정 영역을 확대(zoom)할 수 있습니다. 간단한 "컬러 피커(color picker)"가 커서 위치 아래의 RGB 색상 값을 니트(nits) 단위로 표시합니다.

### 입력 인자(모두 선택 사항) (Input arguments, all optional)

- `imfilepattern`: 불러올 HDR 이미지의 파일 이름 검색 패턴입니다. 예를 들어 `'myimages*.hdr'`는 현재 폴더에서 `'myimages'`로 시작하고 확장자가 `'.hdr'`인 모든 이미지를 불러옵니다. `imfilepattern`을 생략하거나 비워 두면 Psychtoolbox와 MATLAB에 번들된 이미지 파일을 불러옵니다. 또한 이 뷰어는 독일 자르브뤼켄(Saarbruecken)의 막스 플랑크 정보학 연구소(MPI for Informatics)에서 자유롭게 사용할 수 있는 샘플 파일을 다운로드할지 제안합니다. 또 다른 OpenEXR 샘플 이미지 모음은 OpenEXR 웹사이트에서 찾을 수 있습니다: [https://www.openexr.com/downloads.html](https://www.openexr.com/downloads.html)
- `highprecision`: `1`로 설정하면 HDR-10의 기본 10 bpc 고정소수점 출력 대신 부동소수점 16비트(`fp16`) 디스플레이 출력을 요청합니다. `2`로 설정하면 최대 16 bpc 선형 정밀도를 허용하는 16 bpc 고정소수점 프레임버퍼를 요청하지만, 2025년 초 하드웨어 기준 실제로는 최대 12 bpc까지만 지원됩니다. 대부분의 운영체제 + 드라이버 + GPU 조합에서는 이 16 bpc 모드가 실패합니다.
- `windowed`: MS-Windows에서 `1`로 설정하면 창 모드(windowed) HDR을 테스트하기 위해 전체 화면이 아닌 윈도우를 생성합니다. 이 기능은 Linux에서는 아직 지원되지 않으며, Windows-10에서는 때때로 버그가 있거나 기대에 못 미칠 수 있어 Windows-10 또는 GPU 디스플레이 드라이버의 제약으로 전혀 동작하지 않거나 올바르게 동작하지 않을 수 있습니다.
- `scalefactor`: 지정하면 프레임버퍼에 이미지를 그릴 때 색상 강도 값을 스케일링하는 계수로 이 값을 사용합니다. 지정하지 않으면 가끔 썩 좋지 않은 결과를 내는 휴리스틱(heuristic)을 사용합니다.
- `gpudebug`: `1`로 설정하면 Vulkan 드라이버 버그 디버깅에 유용한 추가 저수준 정보를 수집하여 콘솔 창에 출력합니다. 이 옵션은 성능에 영향을 줍니다!

### 주의 사항 (Caveats)

이미지 파일의 단위에서 필요한 선형 니트(Nits) 단위로 픽셀 색상 값을 변환하는 이 뷰어의 공식은 현재로서 할 수 있는 최선 수준입니다. 이미지 파일의 단위가 정확히 무엇을 나타내야 하는지에 대해서는 합의가 거의 없는 편입니다. Radiance 파일(`.hdr`)의 경우 실제로는 복사휘도(Radiance) 단위에서 휘도(Luminance) 단위로 변환해야 하지만, Radiance 파일 형식 명세의 일부 주석에 근거해 고정 상수 `179`를 곱하고 있으며 이것이 일반적인 경우 할 수 있는 최선입니다. 마찬가지로 색역(color gamut) 정보가 인코딩되어 있으면 이를 사용하지만 대개는 존재하지 않으므로, 명세가 권장하는 대로 하드코딩된 "BT-709 유사" 색역을 적용합니다.

OpenEXR 형식 및 기타 형식에서는 이미지 파일이 `sampleToNits`와 `ColorGamut` 정보를 제공하면 이를 사용합니다. 이 경우 올바른 결과가 나와야 하지만, 필자의 샘플 이미지 세트와 인터넷상의 경험에 따르면 자유롭게 배포되는 이미지 상당수(대부분?)에는 실제로 색역과 변환 계수 정의가 빠져 있어 어쩔 수 없이 BT-709 색역과 단위 변환 계수를 가정해야 합니다. 이는 전부는 아니더라도 일부 샘플 이미지에 해당합니다.

결국 본격적인 연구에 사용할 이미지 파일에 올바른 색역과 단위 변환 메타 정보를 인코딩하는 것은 사용자의 책임이며, 이를 피해 갈 방법은 없습니다.

### 제어 키 (Control keys)

스페이스바(`space-bar`)를 눌러 모든 이미지를 순환할 수 있습니다. 위/아래 방향키를 눌러 이미지 강도 스케일링을 변경할 수 있습니다. `ESC` 키를 눌러 뷰어를 종료할 수 있습니다. `'q'` 키를 누르면 부동소수점 정밀도 HDR과 256단계 8비트 양자화 이미지 사이를 전환할 수 있습니다(그다지 유용하지는 않습니다).

### 확대 모드 (Zoom mode)

마우스 왼쪽 버튼을 누르면 확대 모드(zoom mode)가 활성화됩니다. 버튼을 누른 상태에서 마우스를 드래그하면 확대할 영역을 변경할 수 있습니다. 마우스 버튼에서 손을 떼면 선택한 영역이 전체 화면으로 확대되어 표시됩니다. 마우스를 한 번 클릭하면 전체 이미지로 초기화됩니다.

이 파일은 `SimpleHDRDemo.m`의 확장판입니다. Psychtoolbox에서 HDR 디스플레이를 사용하는 더 기본적인 방법은 해당 파일을 참조하십시오.

---

- 원문 파일 경로: `Psychtoolbox/PsychDemos/HDRViewer.m`
