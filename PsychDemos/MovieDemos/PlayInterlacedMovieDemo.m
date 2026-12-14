function PlayInterlacedMovieDemo(moviename)
%
% PlayInterlacedMovieDemo(moviename)
%
% 인터레이스드(interlaced) 동영상 재생을 보여 주는 간단한 데모입니다.
% 동영상의 입력 영상은 간단한 GLSL 디인터레이스 셰이더를 사용해 실행
% 중에(on-the-fly) 디인터레이스됩니다.
%
% 이 데모는 'moviename' 파일에서 동영상을 읽어 한 번 재생한 뒤 종료합니다.
%
% NVidia GeforceFX 5200 이상, ATI Radeon 9600 이상, 또는 Intel GMA 950에서
% 동작해야 합니다.

% History:
% 10/30/05  mk  Wrote it.
% 06/17/13  mk  Cleaned up.

if nargin < 1
    error('Moviename missing! You need to provide the filename of a movie file.');
end;

% KbName을 통합 모드로 전환합니다. 모든 플랫폼에서 OS-X 플랫폼의 키 이름을
% 사용하므로 이 스크립트를 여러 플랫폼에서 이식성 있게 쓸 수 있습니다:
KbName('UnifyKeyNames');
esc=KbName('ESCAPE');
space=KbName('space');

try
    % 자식 프로세스 보호
    AssertOpenGL;
    
    % 검은색 배경의 온스크린 창을 엽니다:
    screen=max(Screen('Screens'));
    win = Screen('OpenWindow', screen, 0);
    
    % 디인터레이스 셰이더를 불러옵니다. 그래픽 하드웨어가 GLSL 또는
    % 프래그먼트 셰이더(fragment shader)를 지원하지 않으면 이 스크립트는
    % 중단됩니다.
    deinterlacer = LoadGLSLProgramFromFiles('EXPDeinterlaceShaderLineDouble',1);
    
    % 디인터레이서를 바인딩하고 초기화합니다:
    glUseProgram(deinterlacer);
    
    % 입력 영상은 Texture 유닛 0에 바인딩됩니다:
    glUniform1i(glGetUniformLocation(deinterlacer, 'Image1'), 0);
    
    % 필드 선택 매개변수의 핸들을 가져옵니다:
    useoddfield=glGetUniformLocation(deinterlacer, 'UseOddField');
    
    
    % 초기 화면을 표시하고 수직 동기(retrace)에 맞춥니다:
    Screen('Flip',win);
    iteration=0;
    abortit=0;
    switchfielddisplayorder=0;
    
    % ESC 키를 누를 때까지 무한 루프로 실행합니다.
    while ~abortit
        iteration=iteration + 1;
        
        % 동영상 파일을 열고 동영상에 대한 기본 정보를 읽어 옵니다:
        [movie movieduration fps imgw imgh] = Screen('OpenMovie', win, moviename);
        fprintf('Movie: %s  : %f seconds duration, %f fps, w x h = %i x %i...\n', moviename, movieduration, fps, imgw, imgh);
        
        i=0;
        
        % 동영상 재생을 시작합니다. 이렇게 하면 실시간 재생 시계와
        % 오디오 트랙(있는 경우)의 재생이 시작됩니다.
        % 재생 속도(playbackrate) = 1, 반복 재생 안 함(looping = 0),
        % 1.0 == 오디오 볼륨 100%로 'movie'를 재생합니다.
        Screen('PlayMovie', movie, 1, 0, 1.0);
        
        % 무한 재생 루프: 비디오 프레임을 가져와 화면에 표시합니다...
        while 1
            i=i+1;
            
            % 현재 재생 시간과 소리에 맞춰 동영상의 다음 프레임을
            % 반환합니다.
            % tex는 Texture 핸들이거나, 아직 새 프레임이 준비되지 않았으면
            % 0이고, 동영상 재생이 끝났으면 -1입니다.
            % pts = 초 단위의 제시 타임스탬프(presentation timestamp)입니다.
            tex = Screen('GetMovieImage', win, movie, 1);
            
            % 유효한 Texture가 반환되었나요?
            if tex<=0
                % 동영상 끝에 도달했으므로 재생 루프를 빠져나옵니다.
                break;
            end
            
            % 인터레이스드 Texture에서 짝수 하프 필드(짝수 행)를 선택합니다.
            % 스페이스 키를 누르면 switchfielddisplayorder를 0과 1 사이에서
            % 토글해 그리는 순서를 바꿀 수 있습니다.
            glUseProgram(deinterlacer);
            glUniform1f(useoddfield, switchfielddisplayorder);
            
            % 디인터레이서를 적용해 새 Texture를 화면에 즉시 그립니다.
            % 디인터레이서는 아직 최근접(nearest neighbour) 필터링에서만
            % 동작하므로 0 플래그를 통해 양선형(bilinear) 필터링을 꺼야 합니다:
            Screen('DrawTexture', win, tex, [], [], [], 0, [], [], deinterlacer);
            
            % 다음 모니터 수직 동기(retrace)에 맞춰 화면을 갱신합니다:
            Screen('Flip', win);
            
            % 인터레이스드 Texture에서 홀수 하프 필드(홀수 행)를 선택합니다:
            glUseProgram(deinterlacer);
            glUniform1f(useoddfield, 1-switchfielddisplayorder);
            
            % 새 Texture를 화면에 즉시 그립니다:
            Screen('DrawTexture', win, tex, [], [], [], 0, [], [], deinterlacer);
            
            % 화면을 갱신합니다:
            Screen('Flip', win);
            
            % Texture를 해제합니다:
            Screen('Close', tex);
            
            % 중단 여부를 확인합니다:
            abortit=0;
            [keyIsDown,secs,keyCode]=KbCheck; %#ok<ASGLU>
            if (keyIsDown==1 && keyCode(esc))
                % 데모 중단 플래그를 설정합니다.
                abortit=1;
                break;
            end
            
            if (keyIsDown==1 && keyCode(space))
                % 짝수 필드와 홀수 필드의 표시 순서를 토글합니다:
                switchfielddisplayorder = 1 - switchfielddisplayorder %#ok<NOPRT>
                KbReleaseWait;
            end
        end
        
        Screen('Flip', win);
        
        % 끝났습니다. 재생을 중지합니다:
        Screen('PlayMovie', movie, 0);
        
        % 동영상 객체를 닫습니다:
        Screen('CloseMovie', movie);
        
        % ...그리고 다시 반복합니다...
    end
    
    % 화면을 닫습니다.
    sca;
    
    % 완료.
    return;
catch %#ok<CTCH>
    % 오류 처리: 모든 창과 동영상을 닫고 모든 리소스를 해제합니다.
    sca;
end
