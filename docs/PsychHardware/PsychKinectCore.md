# PsychKinectCore — Microsoft Kinect 저수준 MEX 드라이버

- 원문: https://psychtoolbox.org/docs/PsychKinectCore
- 확인 날짜: 2026-12-26
- 번역 범위: 전문 (짧은 문서라 전체를 설명으로 재구성, 사용법 목록 포함)

Microsoft Kinect용 Psychtoolbox 드라이버예요. 상자를 제어하고 Kinect 깊이 카메라에서 컬러 이미지와 깊이 이미지를 가져올 수 있어요.

OpenKinect 프로젝트의 자유 소프트웨어 드라이버와 라이브러리를 쓰고 필요로 해요(http://openkinect.org). Libfreenect의 저작권은 2010–2014년 개별 OpenKinect 기여자들에게 있고, Libfreenect는 LGPL v2 이후로 라이선스된 libusb-1.0을 필요로 해요. 자세한 라이선스 정보는 `help InstallKinect`를 보라고 안내해요. PsychKinectCore 드라이버 자체는 MIT 라이선스 조건으로 제공되며, 자세한 내용은 Psychtoolbox 루트 폴더의 `help License.txt`를 보라고 해요. Nicolas Burrus의 Kinect 작업에서 영감을 받은 수학도 일부 쓴다고 적어요.

사용법 목록은 다음과 같아요.

- `kinectPtr = PsychKinect('Open' [, deviceIndex=0][, numbuffers=2]][, bayerFilterMode=1]);`
- `PsychKinect('Close', kinectPtr);`
- `PsychKinect('SetAngle', kinectPtr, angle);`
- `[starttime, fps, cwidth, cheight, dwidth, dheight] = PsychKinect('Start', kinectPtr [, dropframes=0]);`
- `PsychKinect('Stop', kinectPtr);`
- `status = PsychKinect('GetStatus', kinectPtr);`
- `[…old parameter settings in order of inputs… ] = PsychKinect('SetBaseCalibration', kinectPtr, depthsIntrinsics, rgbIntrinsics, rgbRotation, rgbTranslation, depthsUndistort, rgbUndistort, depthBaseAndOffset);`
- `[result, cts, age] = PsychKinect('GrabFrame', kinectPtr [, waitMode=1][, mostrecent=0]);`
- `PsychKinect('ReleaseFrame', kinectPtr);`
- `[imageOrPtr, width, height, channels, extType, extFormat] = PsychKinect('GetImage', kinectPtr [, imtype=0][, returnTexturePtr=0]);`
- `[imageOrPtr, width, height, extType, extFormat] = PsychKinect('GetDepthImage', kinectPtr [, format=0][, returnTexturePtr=0]);`

[역주] 이 페이지는 PsychKinectCore 문서인데 사용법 호출은 전부 PsychKinect(...)로 적혀 있어요. Open 구문에는 닫는 대괄호가 하나 더 있고, 문서 끝에는 `ok<STOUT>`라는 표기가 남아 있어요. GetDepthImage 반환값은 이 목록에서는 extType·extFormat인데 단독 페이지에서는 components·extFormat으로 적혀 있어 실제 반환값 이름은 미확인이에요.
