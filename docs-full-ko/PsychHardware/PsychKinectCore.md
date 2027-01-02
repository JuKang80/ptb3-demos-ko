# PsychKinectCore — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/PsychKinectCore
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [PsychKinectCore — Microsoft Kinect 저수준 MEX 드라이버](../../docs/PsychHardware/PsychKinectCore.md)

---

##### Psychtoolbox > PsychKinectCore

`PsychKinectCore` — Microsoft Kinect용 Psychtoolbox 드라이버입니다.

이 드라이버를 사용하면 Kinect 장치를 제어하고 Kinect 깊이 카메라에서 컬러 이미지와 깊이 이미지를 가져올 수 있습니다.

이 드라이버는 OpenKinect 프로젝트의 자유 소프트웨어 드라이버와 라이브러리를 사용하며 이를 필요로 합니다(감사합니다!): https://openkinect.org

Libfreenect의 저작권은 2010–2014년 개별 OpenKinect 기여자들에게 있습니다(Copyright (C) 2010 - 2014 individual OpenKinect contributors).
Libfreenect는 LGPL v2 이상으로 라이선스된 `libusb-1.0`을 필요로 합니다.
더 자세한 라이선스 정보는 `help InstallKinect`를 참고합니다.

`PsychKinectCore` 드라이버는 MIT 라이선스 조건에 따라 제공됩니다.
자세한 내용은 Psychtoolbox 루트 폴더에서 `help License.txt`를 참고합니다.

이 드라이버는 또한 Nicolas Burrus의 Kinect 연구에서 영감을 얻은 일부 수식을 사용합니다:
https://nicolas.burrus.name/index.php/Research/KinectCalibration

### 사용법 (Usage)

```matlab
kinectPtr = PsychKinect('Open' [, deviceIndex=0][, numbuffers=2]][, bayerFilterMode=1]);
PsychKinect('Close', kinectPtr);
PsychKinect('SetAngle', kinectPtr, angle);
[starttime, fps, cwidth, cheight, dwidth, dheight] = PsychKinect('Start', kinectPtr [, dropframes=0]);
PsychKinect('Stop', kinectPtr);
status = PsychKinect('GetStatus', kinectPtr);
[...old parameter settings in order of inputs... ] = PsychKinect('SetBaseCalibration', kinectPtr, depthsIntrinsics, rgbIntrinsics, rgbRotation, rgbTranslation, depthsUndistort, rgbUndistort, depthBaseAndOffset);
[result, cts, age] = PsychKinect('GrabFrame', kinectPtr [, waitMode=1][, mostrecent=0]);
PsychKinect('ReleaseFrame', kinectPtr);
[imageOrPtr, width, height, channels, extType, extFormat] = PsychKinect('GetImage', kinectPtr [, imtype=0][, returnTexturePtr=0]);
[imageOrPtr, width, height, extType, extFormat] = PsychKinect('GetDepthImage', kinectPtr [, format=0][, returnTexturePtr=0]);
```

`ok<STOUT>`
