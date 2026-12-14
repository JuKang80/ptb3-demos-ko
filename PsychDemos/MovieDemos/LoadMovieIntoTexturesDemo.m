function LoadMovieIntoTexturesDemo(moviename, fromTime, toTime, indexisFrames, benchmark, async, preloadSecs, specialflags, pixelFormat)
%
% LoadMovieIntoTexturesDemo(moviename [, fromTime=0][, toTime=end][, indexisFrames=0][, benchmark=0][, async=0][, preloadSecs=1][, specialflags=0][, pixelFormat=4])
%
% 이 데모는 동영상을 표준 Psychtoolbox Texture로 불러와, 제시 타이밍과
% 제시 순서를 정밀하게 제어하는 구현 방법을 보여 줍니다.
%
% 매개변수:
% moviename - 사용할 동영상 파일의 이름입니다. 지정하지 않으면
% PTB에 포함된 간단한 DualDiscs 충돌 동영상을 사용합니다.
%
% fromTime - 동영상을 Texture로 읽어 들이기 시작할 시간(초)입니다.
% 지정하지 않으면 동영상 시작 지점이 기본값입니다.
%
% toTime - 동영상을 Texture로 읽어 들일 종료 시간(초)입니다.
% 지정하지 않으면 동영상 끝 지점이 기본값입니다.
%
% indexIsFrames - 1로 설정하면 fromTime과 toTime 매개변수를 초 단위 대신
% 프레임 인덱스(첫 프레임은 0)로 해석합니다. 2로 설정하면 동영상 로딩을
% 멈출 시점을 결정할 때 제시 타임스탬프를 무시합니다. 시간 인코딩이 깨진
% 일부 동영상에서 로딩이 너무 일찍 끝나는 것을 막기 위해 필요합니다.
%
% benchmark - 이 매개변수를 1로 설정하면 데모가 동영상 로딩에 걸리는 시간과,
% 동영상이 Texture로 모두 로딩된 뒤 수직 새로고침과 동기화하지 않고 표시할 수
% 있는 최대 표시 속도를 계산합니다. 화면의 진행 상황 피드백은 모두
% 비활성화됩니다. 주로 서로 다른 동영상 파일 형식과 코덱이 특정 머신에서
% 얼마나 효율적인지 벤치마크할 때 유용합니다. 2로 설정하면 동영상 로딩 중
% 중단 키 검사까지 비활성화하여, 키보드 검사에 걸리는 시간이 벤치마크 결과를
% 오염시키는 것을 배제합니다. 3으로 설정하면 로딩 단계에서 키보드 조회도
% 건너뛰고, Texture를 비디오 메모리에 쌓아 두지 않고 하나 로딩한 뒤 곧바로
% 버립니다. 이는 프레임을 가져와 화면에 제시한 뒤 버리는 일반적인 동영상
% 재생 방식과 더 비슷합니다. 이 설정은 Screen()의 다른 디코딩 경로를
% 검사합니다. 4로 설정하면 동영상 디코딩 성능만 검사하고 실제 제시용
% Psychtoolbox Texture 생성은 생략합니다. 이렇게 하면 비디오 디코더에서 쓰는
% 연산 시간과 그래픽 드라이버 또는 그래픽 카드에서 소모되는 시간을 분리할 수
% 있습니다.
%
% async - 이 매개변수를 4로 설정하면 비디오 디코딩 엔진이 'preloadSecs'초
% 분량의 비디오 데이터를 미리 프레임 단위로 버퍼링합니다. 오디오-비디오
% 동기화가 필요한 재생에는 적합하지 않지만, 순수한 비디오 재생에서는 디코딩과
% 제시를 더 분리하고 매우 까다로운 재생 환경에서 성능 향상을 기대할 수
% 있습니다.
%
% preloadSecs - async == 4일 때 몇 초 분량의 비디오를 미리 버퍼링할지
% 지정합니다. 최대 시간(초)을 지정하거나, -1을 지정하면 무제한으로 미리
% 버퍼링합니다.
%
% specialflags - 'OpenMovie'에 전달할 특수 플래그입니다. 예를 들어 1로
% 설정하면 설치된 그래픽 카드가 지원하는 경우 더 높은 성능을 위해 YUV
% Texture 사용을 시도합니다. 4로 설정하면 자체 내장 YUV 디코더를 사용해 항상
% YUV 디코딩을 수행합니다. 기능과 유연성은 다소 제한적일 수 있지만 최고
% 성능이 필요할 때 유용합니다.
%
% pixelFormat - 만들 비디오 Texture의 형식입니다. 1 = Luminance/Grayscale
% 전용, 2 = Luminance+Alpha, 3 = RGB color, 4 = RGBA, 5 = YUV-422 packed
% pixel, 6 = YUV-I420 planar format. 5와 6은 Y8-Y800 planar luminance 전용
% 형식입니다. 모든 형식이 모든 GPU, 운영체제 및 비디오 코덱에서 지원되는 것은
% 아닙니다. 기본값은 4 = RGBA 채널당 8비트입니다.
%
%
% 데모 동작 방식: 소스 코드를 읽어 보세요. 주석이 잘 달려 있습니다 ;-)
%
% 이 데모는 동영상을 Texture로 "미리 로딩"합니다:
% 시행을 시작하기 전에 동영상 전체를 PTB Texture로 읽어 들입니다. 그런 다음
% PlayMoviesDemo에서처럼 Texture를 빠르게 연달아 제시합니다. 이 방식의
% 장점은 표시 타이밍과 표시 순서를 정확히 제어할 수 있다는 점입니다. 원하는
% 순서와 원하는 속도(하드웨어가 허용하는 범위 내)로 프레임을 표시할 수
% 있습니다. 단점은 동영상 전체를 로딩해야 해서 시행 준비 시간이 길어지고,
% 현재 프레임만 유지하는 대신 n개의 프레임을 모두 메모리에 보관하므로 메모리
% 사용량이 많아지며, 영상과 소리를 동기화해 재생할 수 없다는 것입니다.
%
% 조금 더 흥미롭게 활용하려면, 이 데모로 짧은 비디오 클립을 "둘러보며"
% 관심 있는 부분을 선택할 수 있습니다.
%

% History:
% 12/25/05  mk  Wrote it.
% 02/03/06  mk  Adapted for use on Windows.
% 09/03/09  mk  Add support for frameindex seeking instead of timeindex.
% 30/06/12  mk  Add benchmarking support for new GStreamer modes.
% 17/06/13  mk  Cleanup for QT removal.

% 자식 프로세스 보호: OSX / OpenGL Psychtoolbox에서 실행되는지 확인합니다.
% 그렇지 않으면 중단합니다:
AssertOpenGL;

% KbName을 통합 모드로 전환합니다. 이 스크립트의 이식성을 위해 모든
% 플랫폼에서 OS-X 플랫폼의 키 이름을 사용합니다:
KbName('UnifyKeyNames');

esc=KbName('ESCAPE');
space=KbName('SPACE');
right=KbName('RightArrow');
left=KbName('LeftArrow');

if nargin < 1
    moviename = [];
end

if isempty(moviename)
    % 기본 동영상은 자체 제작한 원반 충돌 동영상입니다:
    moviename = [ PsychtoolboxRoot 'PsychDemos/MovieDemos/DualDiscs.mov' ];
end;

if nargin < 2
    % 기본값은 동영상 시작 지점입니다:
    fromTime=0;
end;

if isempty(fromTime)
    fromTime=0;
end

if nargin < 3
    % 기본값은 동영상 끝 지점입니다:
    toTime=100000;
end;

if isempty(toTime)
    % 기본값은 동영상 끝 지점입니다:
    toTime=100000;
end;

if nargin < 4
    indexisFrames = [];
end

if isempty(indexisFrames)
    indexisFrames = 0;
end

if nargin < 5
    benchmark = [];
end;

if isempty(benchmark)
    benchmark = 0;
end;

if nargin < 6
    async = [];
end

if nargin < 7
    preloadSecs = [];
end

if nargin < 8
    specialflags = [];
end

if nargin < 9
    pixelFormat = [];
end

fprintf('Loading movie %s ...\n', moviename);
try    
    % 배경색은 회색입니다:
    background=[128, 128, 128];

    % 온스크린 창을 엽니다. 다중 디스플레이 환경에서는 번호가 가장 높은
    % 디스플레이를 사용합니다:
    screen=max(Screen('Screens'));

    % 기본 설정(검은 배경, 전체 화면, 32비트 색심도, 더블 버퍼링)으로
    % 화면을 엽니다:
    [win, winrect] = Screen('OpenWindow', screen); % , 0, [0 0 800 600]);
    
    % 마우스 커서를 숨깁니다:
    HideCursor;
    
    % 화면을 배경색으로 지웁니다:
    Screen('FillRect', win, background);
    
    % 안내 문구를 표시합니다...
    tsize=20;
    Screen('TextSize', win, tsize);
    Screen('DrawText', win, 'Loading movie into textures. Please wait...',40, 100);    

    % 시작 화면을 표시하려고 Flip합니다:
    Screen('Flip',win);
        
    % 동영상 파일을 열고 길이, 프레임 레이트, 비디오 프레임의 너비와 높이
    % 같은 정보를 조회합니다...
    
    % 일부 레거시 Screen() mex 파일은 pixelFormat 플래그를 지원하지 않으므로,
    % 사용하지 않는 경우에는 이를 생략해 오류로 중단되지 않도록 합니다:
    if ~isempty(pixelFormat)
        % pixelFormat을 사용합니다:
        [movie movieduration fps imgw imgh] = Screen('OpenMovie', win, moviename, async, preloadSecs, specialflags, pixelFormat);
    else
        % pixelFormat 없이 호환되는 레거시 호출:
        [movie movieduration fps imgw imgh] = Screen('OpenMovie', win, moviename, async, preloadSecs, specialflags);
    end
    
    % Texture 로딩을 시작할 요청된 시간 인덱스로 이동합니다:
    if indexisFrames
        Screen('SetMovieTimeIndex', movie, fromTime, 1);
    else
        Screen('SetMovieTimeIndex', movie, fromTime, 0);
    end
    
    movietexture=0;     % 현재 동영상 프레임의 Texture 핸들.
    lastpts=-1;         % 마지막 프레임의 제시 타임스탬프.
    pts=-1;
    count=0;            % 로딩된 동영상 프레임 수.
    
    % 최대 할당 크기를 알 수 있으면 texids와 texpts를 미리 할당합니다:
    if (movieduration > 0) && (movieduration < intmax) && (fps > 0)
        texids = zeros(1, ceil(movieduration * fps));
        texpts = zeros(1, ceil(movieduration * fps));
    end
    
    % 벤치마크 모드 4에서는 디코딩된 비디오 프레임을 실제 Texture로 변환하지
    % 않습니다. 대신 곧바로 버리므로 실제 비디오 디코딩에 걸리는 시간만
    % 벤치마크할 수 있습니다:
    if benchmark == 4
        % Texture 생성 전에 가져온 비디오 프레임을 버립니다:
        dontfetch = 2;
    else
        % 디코딩된 비디오 프레임을 Texture로 변환합니다:
        dontfetch = 0;
    end

    % 비동기 버퍼링 모드에서는 미리 디코딩과 미리 버퍼링이 실제로 일어나도록
    % 재생 엔진을 시작해야 합니다:
    if bitand(async, 4)
        % 정상 속도의 100배로 반복 없이 소리 없이 재생합니다:
        Screen('PlayMovie', movie, 100, 0, 0);
        WaitSecs(5);
    end
    
    tloadstart=GetSecs;
    
    % 동영상 → Texture 변환 루프:
    while (movietexture>=0) && ((~indexisFrames && (pts < toTime)) || (indexisFrames && (fromTime + count <= toTime)))
            % 이 호출은 동영상에서 새 프레임이 도착할 때까지 기다립니다. 새
            % 프레임이 준비되면 비디오 프레임을 Psychtoolbox Texture 이미지로
            % 변환하고 그 핸들을 'movietexture'에 반환합니다. 'pts'는 이른바
            % 제시 타임스탬프로, 이 비디오 프레임을 화면에 표시해야 하는
            % 시간(동영상 시작 이후 초)입니다.
            % 사용 가능한 유효한 비디오 Texture가 없으면 이 함수는 0인 Texture
            % 핸들을 반환해 이를 알립니다. 동영상 끝에 도달해 더 이상 새
            % Texture가 나오지 않으면 -1 핸들을 반환해 동영상 끝을 나타냅니다.
            % 1 플래그는 새 프레임이 도착할 때까지 기다리라는 뜻입니다. 이
            % 명령을 다시 호출하면 동영상의 다음 프레임을 가져옵니다.
            % 'dontfetch'를 2로 설정하면 새 프레임을 버리기만 하고 실제 PTB
            % Texture 대신 프레임을 버렸음을 뜻하는 1을 반환합니다. 프레임을
            % 건너뛰며 동영상을 빠르게 훑어보거나, 실제 Texture 생성과 그리기
            % 오버헤드 없이 비디오 디코더를 벤치마크할 때 사용할 수 있습니다:
            [movietexture pts] = Screen('GetMovieImage', win, movie, 1, [], [], dontfetch);
            
            % 유효하고 *새로운* Texture인가요? pts가 *lastpts보다 작으면*
            % 동영상 끝을 지나친 것입니다. 이 경우 시간은 자동으로 0으로
            % 래핑됩니다. 이를 확인하지 않으면 무한 루프에 빠집니다!
            if (movietexture > 0) && ((pts >= lastpts) || (indexisFrames == 2))
                % 나중에 사용하려고 Texture 핸들과 정확한 동영상 타임스탬프를
                % 배열에 저장합니다:
                count=count + 1;
                
                % 벤치마크 모드 0~3에서만 Texture를 저장합니다.
                if (benchmark ~= 3) && (benchmark ~= 4)
                    texids(count)=movietexture;
                    texpts(count)=pts;
                else
                    % 모드 3 또는 4. 일반적인 동영상 재생과 비슷하게 Texture를
                    % 바로 그리고 삭제하거나, 모드 4에서는 아예 그리지 않습니다:
                    if benchmark ~=4
                        %Screen('TextSize', movietexture, 60);
                        %DrawFormattedText(movietexture, num2str(count), 'center', 'center', [255 255 0]);
                        Screen('DrawTexture', win, movietexture, [], winrect, [], 0);
                        Screen('Close', movietexture);
                        Screen('Flip', win, [], 2, 2);
                    end
                end
                lastpts=pts;
            else
                break;
            end

            % 중단을 허용합니다...
            if (benchmark < 2) && KbCheck
                break;
            end
            
            if (benchmark==0)
                % 진행 텍스트를 표시합니다:
                Screen('DrawText', win, ['Loaded texture ' num2str(count) '...'],40, 100);
                Screen('Flip',win);
            end
    end;
    
    if (benchmark>0)
        % 동영상 로딩 및 변환 속도를 초당 프레임 수로 계산합니다.
        loadrate = count / (GetSecs - tloadstart);
        % 같은 속도를 초당 메가픽셀 단위로 계산합니다:
        loadvolume = loadrate * imgw * imgh / 1024 / 1024;

        fprintf('Movie to texture conversion speed is %f frames per second == %f Megapixels/second.\n', loadrate, loadvolume);
    end;

    if bitand(async, 4)
        % "재생"을 중지합니다:
        Screen('PlayMovie', movie, 0, 0, 0);
    end
    
    if (benchmark == 3) || (benchmark == 4)
        count = 0;
    end
    
    % 이제 (바라건대) 요청한 동영상 부분이 로딩되어 표준 PTB Texture로
    % 변환되었습니다. 루프에서 'DrawTexture' 명령을 사용해 Texture를 표시하면
    % 됩니다...
    
    % 화면을 배경색으로 지웁니다:
    Screen('Flip',win);
    
    currentindex=1;
    autoplay=0;
    
    totalcount = 0;
    tstart=GetSecs;
    
    % 둘러보기 및 그리기 루프:
    while(count>0)
        % Texture 'currentindex'를 그립니다
        Screen('DrawTexture', win, texids(currentindex));

        if (benchmark==0)
            % 도움말 텍스트를 그립니다:
            [x, y]=Screen('DrawText', win, 'Press left-/right cursor key to navigate in movie, SPACE to toggle playback, ESC to exit.',10, 40); %#ok<ASGLU>
            [x, y]=Screen('DrawText', win, ['Framerate(fps): ' num2str(fps) ', total duration of movie (secs) ' num2str(movieduration)],10, y+10+tsize); %#ok<ASGLU>

            % 동영상의 현재 위치 정보를 그립니다:
            Screen('DrawText', win, ['Frame ' num2str(currentindex) ' of ' num2str(count) ' : Timeindex(secs) = ' num2str(texpts(currentindex))], 10, y + 10 + tsize);

            % 그린 내용을 표시합니다:
            Screen('Flip', win);

            % 키 입력을 확인합니다:
            [keyIsDown, secs, keyCode]=KbCheck; %#ok<ASGLU>
            if keyIsDown
                if (keyCode(esc))
                    % 종료
                    break;
                end;

                if (keyCode(space))
                    % SPACE 키로 재생을 토글합니다.
                    autoplay=1-autoplay;
                end;

                if (keyCode(right) && currentindex<count)
                    % 한 프레임 앞으로:
                    currentindex=currentindex+1;
                end;
                if (keyCode(left) && currentindex>1)
                    % 한 프레임 뒤로:
                    currentindex=currentindex-1;
                end;

                % 키를 뗄 때까지 기다립니다:
                KbReleaseWait;
            end;
        else
            % 벤치마크 모드: 키를 누를 때까지 반복합니다.
            Screen('Flip', win, 0, 2, 2);
            totalcount=totalcount + 1;
            autoplay=1;
            
            if KbCheck
                break;
            end;
        end;
        
        % 자동 재생 모드에서는 프레임 인덱스를 갱신합니다:
        if autoplay==1
            currentindex=mod(currentindex, count) + 1;
        end;
    end;
    
    % 완료. 마지막으로 한 번 Flip해 회색 배경을 표시합니다:
    Screen('Flip', win);
    
    if (benchmark>0)
        playbackrate = totalcount / (GetSecs - tstart);
        playbackvolume = playbackrate * imgw * imgh / 1024 / 1024;
        fprintf('Movietexture playback rate is %f frames per second == %f Megapixels/second.\n', playbackrate, playbackvolume);
    end;
    
    if benchmark ~= 3
        % 모든 Texture를 해제합니다...
        Screen('Close', texids(1:count));
    end
    
    % 동영상 파일을 닫습니다.
    Screen('CloseMovie', movie);
   
    ShowCursor;
    sca;
    fprintf('Done. Bye!\n');
    return;

catch %#ok<CTCH>
    % 오류 처리: 모든 창과 동영상을 닫고 모든 리소스를 해제합니다.
    ShowCursor;
    sca;
    psychrethrow(psychlasterror);
end;
