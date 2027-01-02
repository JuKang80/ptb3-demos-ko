# DisplayUndistortionHalfCylinder — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/DisplayUndistortionHalfCylinder
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [DisplayUndistortionHalfCylinder — 반원통·구면 스크린 투사용 대화형 왜곡 보정](../../docs/PsychGLImageProcessing/DisplayUndistortionHalfCylinder.md)

---

##### > Psychtoolbox > PsychGLImageProcessing

원통(cylinder) 또는 구면(sphere) 투사용 기하학 디스플레이 캘리브레이션 파일을 생성합니다.

주의(CAUTION): 이 함수는 아직 완전히 구현되고 테스트되지 않았습니다. 목적에 맞게 동작하지 않을 수 있으며 완전히 잘못된 결과를 낼 수도 있습니다.

### 사용법 (Usage)

```matlab
DisplayUndistortionHalfCylinder([calibfilename][, screenid]);
```

평면 스크린 이미지를 반원통형(half-cylindrical) 투사 표면에 투사하기 위한 디스플레이 캘리브레이션 파일을 준비합니다.

이 스크립트는 스크린 `screenid`(이 매개변수를 생략하면 자동 선택된 스크린)에 캘리브레이션 격자를 표시합니다. 아래에 안내된 키를 사용해 원통형 투사 표면에 최적으로 정렬될 때까지 격자를 수정합니다. `s` 키를 눌러 최종 캘리브레이션 설정을 `calibfilename` 파일(이 매개변수를 생략하면 자동 선택된 기본 파일 이름)에 저장합니다. `ESCape` 키를 눌러 절차를 종료합니다.

저장된 캘리브레이션 파일은 추후 이 스크립트가 종료될 때 표시하는 명령 시퀀스를 통해 실험 스크립트에서 불러와 적용할 수 있습니다.

키와 의미:
- `ESCape`: 스크립트를 종료합니다. 저장하지 않은 변경 사항은 사라집니다.
- `s`: 현재 설정을 캘리브레이션 파일에 저장합니다.
- `r`: 회전 각도(rotation angle)를 변경합니다.
- `t`: 출력 이미지의 평행이동(translation)을 변경합니다.
- `o`: 출력 이미지의 크기를 변경합니다.
- `i`: 입력 이미지의 크기를 변경합니다.
- `w`: 구면 곡률 보정(sphere curvature correction)을 위한 반지름 거리 `R`에서의 투사 영역 너비(cm 단위)를 변경합니다.
- `b`: 구면 곡률 보정을 위한 구면 투사 스크린의 반지름(radius)을 변경합니다.

구면 재매핑(spherical remapping)에 사용되는 `roff` 및 `rpow` 계수를 완전히 이해하려면 `edit SphereProjectionShader.frag.txt`를 입력해 워프 셰이더 코드를 확인합니다. 또한 Psychtoolbox 포럼 메시지 11660도 참고합니다.

방향키(Arrow keys)는 `r`, `t`, `o` 또는 `i` 키로 선택한 매개변수를 변경합니다.

---

- 원문 파일 경로: `Psychtoolbox/PsychGLImageProcessing/DisplayUndistortionHalfCylinder.m`
