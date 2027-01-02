# CylinderAnnulusOpenGLDemo — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/CylinderAnnulusOpenGLDemo
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [CylinderAnnulusOpenGLDemo — 2D 텍스처 3D 원통 매핑 OpenGL 데모](../../docs/PsychDemos/CylinderAnnulusOpenGLDemo.md)

---

##### > Psychtoolbox > PsychDemos > OpenGL4MatlabDemos

```matlab
CylinderAnnulusOpenGLDemo([patternType=0][, multiSample=0])
```

이 데모는 MATLAB 스크립트에서 OpenGL 명령을 사용하여 2D 이미지를 3D 원통(cylindrical) 표면에 매핑하는 방법을 시연합니다.

MATLAB의 `imread()` 함수로 파일시스템에서 지구 표면 JPEG 이미지를 불러온 뒤, `Screen('MakeTexture')`로 이를 Psychtoolbox 텍스처로 변환하고, `Screen('GetOpenGLTexture')`를 통해 표준 OpenGL 호환 텍스처로 제공합니다. 이 표준 텍스처는 표준 OpenGL 명령을 사용해 원통에 적용되며, 마지막으로 단순한 애니메이션 루프에서 회전하는 객체로 원통을 그립니다. 결과적으로 회전하는 원통이 화면에 표시됩니다.

아무 키나 누르면 데모가 중지되고 종료됩니다.

선택 매개변수 `multiSample`을 사용하면 이를 지원하는 하드웨어에서 픽셀당 `multiSample`개 샘플로 안티앨리어싱(anti-aliased) 그리기를 활성화할 수 있습니다.

선택 매개변수 `patternType`에 0이 아닌 값을 지정하면 "지구 표면 텍스처 이미지" 대신 특정 패턴을 회전하는 원통에 적용할 수 있습니다. 이는 알고리즘 기반 텍스처 생성과, 고주파 경계 등의 화질을 개선하기 위한 삼선형 밉맵 필터링(trilinear mipmap filtering)의 사용을 시연합니다.

- `0`: 지구 표면 JPEG 이미지.
- `1`: 체커보드(Checkerboard) 패턴.
- `2`: 단순 수직 고리(Simple vertical annulus).

OpenGL Red Book은 OpenGL 프로그래밍을 위한 훌륭한 입문서이자 참고서입니다. Release 1.0은 온라인에서 볼 수 있으며, 이후 판본은 서점에서 구입할 수 있습니다:

http://www.opengl.org/documentation/red_book_1.0/

### 추가 정보, 코드 샘플, 튜토리얼, 온라인 문서

http://www.opengl.org

지구 표면 JPEG 이미지는 Linux/KDE 애플리케이션 `kdeworldclock`에서 가져왔습니다. `kdeworldclock`과 그 구성 요소는 GPL 라이선스로 배포됩니다.

---

- 원문 파일 경로: `Psychtoolbox/PsychDemos/OpenGL4MatlabDemos/CylinderAnnulusOpenGLDemo.m`
