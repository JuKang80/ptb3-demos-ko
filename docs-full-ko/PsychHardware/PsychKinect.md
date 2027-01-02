# PsychKinect — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/PsychKinect
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [PsychKinect — Microsoft Kinect 깊이 카메라 고수준 드라이버](../../docs/PsychHardware/PsychKinect.md)

---

##### > Psychtoolbox > PsychBasic

`PsychKinect` — Microsoft Kinect 깊이 카메라를 제어하고 접근합니다.

이 함수는 Microsoft Kinect 장치에 편리하게 접근할 수 있게 해 주는 고수준 드라이버입니다. Kinect는 깊이를 감지하는 "3D 카메라"입니다. Kinect는 일반 USB 웹캠과 같은 표준 컬러 카메라로 구성되어 있어 RGB8 색상, 640x480 픽셀 해상도로 초당 최대 30프레임까지 장면을 캡처할 수 있습니다. 또한 각 "픽셀"이 카메라로부터 얼마나 떨어져 있는지 거리를 측정하는 깊이 센서를 갖추고 있습니다. Kinect는 깊이 정보가 포함된 컬러 이미지를 제공하며, 이를 활용해 관찰된 시각 장면의 3D 구조를 추정하고 장면의 3D 재구성(3D reconstruction)을 수행할 수 있습니다.

Kinect의 기본 기능을 시연하기 위해 `PsychKinect`를 사용하는 두 가지 데모인 `KinectDemo`와 `Kinect3DDemo`를 참고합니다.

`PsychKinect`는 내부적으로 Kinect와 실제로 통신하는 `PsychKinectCore` MEX 파일을 사용합니다.

이 드라이버는 현재 Microsoft Windows에서 MATLAB 버전 7.4(R2007a) 이상을 지원합니다. 또한 GNU/Linux의 MATLAB 또는 Octave, 그리고 Intel 기반 Macintosh 컴퓨터의 OS/X에서 MATLAB 또는 Octave를 지원합니다. 이 드라이버는 Linux 및 OS/X에서 모든 버전의 Microsoft Kinect를 지원하지만, Microsoft Windows에서는 현재 오리지널 XBOX-360 Kinect만 지원합니다.

이 드라이버를 사용하려면 다음이 필요합니다.

1. Microsoft Kinect (2010년 12월 기준 약 150달러).
2. Kinect를 컴퓨터의 표준 USB 포트에 연결하기 위한 인터페이스 케이블 — 별도로 판매되거나 단품 Kinect에 포함되어 있습니다.
3. `OpenKinect` 프로젝트에서 제공하는 무료 오픈소스 `libfreenect` + `libusb` 라이브러리 및 드라이버 (홈페이지: https://www.openkinect.org).

이러한 라이브러리를 별도로 설치해야 하며, 그렇지 않으면 드라이버가 `"Invalid MEX file"` 오류를 내며 중단됩니다.

설치 방법과 라이선스 조건은 `help InstallKinect`를 입력하여 확인합니다.

### 하위 함수 (Subfunctions)

대부분의 함수는 `PsychKinectCore()` MEX 파일의 일부이므로, 평소와 같이 `PsychKinectCore FUNCTIONNAME ?`를 입력하여 도움말을 볼 수 있습니다. 여기서 `FUNCTIONNAME`은 도움말을 확인하려는 함수 이름입니다.

```matlab
PsychKinect('Shutdown');
```
- `PsychKinect`의 모든 내부 리소스를 해제합니다.

```matlab
PsychKinect('ApplyCalibrationFile', kinect, calibFileName);
```
- `rgbDemo` 소프트웨어로 생성된 `.yml` 보정 파일 `calibFileName`에서 Kinect 보정 데이터를 불러와 핸들 `kinect`에 해당하는 Kinect에 적용합니다.

```matlab
kobject = PsychKinect('CreateObject', window, kinect [, oldkobject]);
```
- 주어진 `kinect` 핸들로 지정된 Kinect 장치를 사용하여 지정된 `window`에 대한 새 `kobject`를 생성합니다. `oldkobject`가 제공되면 메모리와 리소스를 절약하기 위해 `oldkobject`를 재활용합니다. 그렇지 않으면 새 객체를 생성합니다.

2D 모드가 필요하므로 `Screen('BeginOpenGL', window);`와 `Screen('EndOpenGL', window);` 호출 사이에서는 사용하지 않아야 합니다.

`kobject`는 Kinect가 감지한 장면의 3D 기하 구조를 인코딩합니다. 이는 `PsychKinect('GrabFrame', kinect);`로 선택한 Kinect의 현재 "3D 비디오 프레임"에 해당합니다. `kobject`는 직접 접근할 수 있으며(구조체 변수임), 화면 표시와 처리를 위해 다른 `PsychKinect` 함수에 전달할 수도 있습니다.

```matlab
PsychKinect('DeleteObject', window, kobject);
```
- 주어진 `window`의 `kobject`가 더 이상 필요하지 않을 때 삭제합니다. 작업 루프 중에는 계산 효율성을 위해 `kobject`를 다음 `PsychKinect('CreateObject', ...);` 호출의 `oldkobject` 인자로 전달하여 재활용할 수도 있습니다.

2D 모드가 필요하므로 `Screen('BeginOpenGL', window);`와 `Screen('EndOpenGL', window);` 호출 사이에서는 사용하지 않아야 합니다.

```matlab
PsychKinect('DrawObject', window, kobject [, drawtype=0]);
```
`kobject`에 저장된 3D 장면을 선택된 `window`에 그립니다. 이때 현재 `OpenGL` 설정을 사용합니다. `drawtype`은 선택 인자이며 렌더링 방식을 정의합니다. `0`(기본값)은 감지된 모든 3D 점을 컬러 포인트 클라우드(point-cloud)로 그립니다. `1`은 조밀한 텍스처 3D 표면 메시(dense textured 3D surface mesh)를 그립니다.

3D 모드가 필요하므로 이 함수는 반드시 `Screen('BeginOpenGL', window);`와 `Screen('EndOpenGL', window);` 호출 사이에 감싸서 호출해야 합니다.

---

**경로 (Path)** | [GitHub에서 최신 버전 받기](https://raw.github.com/Psychtoolbox-3/Psychtoolbox-3/beta/Psychtoolbox/PsychBasic/PsychKinect.m) | [변경 이력 보기](https://github.com/Psychtoolbox-3/Psychtoolbox-3/commits/beta/Psychtoolbox/PsychBasic/PsychKinect.m)

`Psychtoolbox/PsychBasic/PsychKinect.m`
