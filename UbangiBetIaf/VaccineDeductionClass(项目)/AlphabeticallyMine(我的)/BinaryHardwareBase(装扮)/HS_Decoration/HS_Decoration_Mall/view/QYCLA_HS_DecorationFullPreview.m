
#import "QYCLA_HS_DecorationFullPreview.h"
#import <SVGAPlayer.h>
#import <SVGAParser.h>

//#import "UIView+VAP.h"
#import "QGVAPWrapView.h"
#import "QYCLA_DownloadTool.h"
#import "QYCLA_CZHFileTool.h"

@interface QYCLA_HS_DecorationFullPreview ()<SVGAPlayerDelegate,HWDMP4PlayDelegate,VAPWrapViewDelegate>

@property (nonatomic, strong) QGVAPWrapView *vapView;

@property (nonatomic, strong) SVGAPlayer *player;
@property (nonatomic, strong) SVGAParser *qyParm_parser;
@property (nonatomic, strong) UIView *preview_back;

@property (nonatomic, strong) QYCLA_BUserImageView *avatarView;

@property (nonatomic, assign) HSDecorationCate cate;

@end

@implementation QYCLA_HS_DecorationFullPreview

-(instancetype)initWithFrame:(CGRect)frame{
    if (self = [super initWithFrame:frame]) {
        [self configUI];
    }
    return self;
}

-(void)configUI{
    [self addSubview:self.preview_back];
    [self addSubview:self.player];
    [self addSubview:self.avatarView];
    
    [@[self.preview_back, self.player] mas_makeConstraints:^(MASConstraintMaker *make) {
        make.edges.equalTo(self);
    }];
    
    [self.avatarView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerX.equalTo(self);
        make.centerY.equalTo(self).offset((kStatusBarHeight - 20.0) / 2.0);
        make.width.height.offset(kScaleWidth(60.0));
    }];
}

-(void)svgaPlayerDidFinishedAnimation:(SVGAPlayer *)player{
    if (self.cate != HSDecorationCateHold) {
        [self removeFromSuperviewMy];
    }
}


-(void)previewItem:(QYCLA_DecorationBaseModel *)model category:(HSDecorationCate)cate{
    _cate = cate;
    self.player.loops = cate == HSDecorationCateHold? 99999:1;
    self.avatarView.hidden = cate != HSDecorationCateHold;
    
    if (model.ornament_mp4_source.isNotBlank) {
        self.player.hidden = true;
        self.vapView.hidden = false;
        [self playMp4Ornament:model];
        return;
    }
    self.player.hidden = false;
    self.vapView.hidden = true;
    if ([model.ornament_source hasSuffix:@"svga"]) {
        kWeakObj(self);
        [self.qyParm_parser parseWithURL:[NSURL URLWithString:model.ornament_source] completionBlock:^(SVGAVideoEntity * _Nullable videoItem) {
            
            kStrongObj(self);
            if (videoItem != nil) {
        
                self.player.videoItem = videoItem;
                [self.player startAnimation];
                
                [self proessMount :model];
            }
            
        } failureBlock:^(NSError * _Nullable error) {
            
        }];
    } else {
        [self removeFromSuperviewMy];
    }
}


- (void)playMp4Ornament:(QYCLA_DecorationBaseModel *)model {
    NSString *giftDirectory = [QYCLA_CZHFileTool qyFunc_getDirectoryWithFileType:CZHFileToolTypeGift];
    NSString *giftName = [NSString stringWithFormat:@"/%@%@.%@",model.ornament_id,model.ornament_name,model.ornament_mp4_source];

    NSString *filepath = kstrForMat(giftDirectory, giftName);
    BOOL qyParm_isExist = [[NSFileManager defaultManager]fileExistsAtPath:filepath];
    if (qyParm_isExist) {
        dispatch_async(dispatch_get_main_queue(), ^{
            [self.vapView playHWDMP4:filepath repeatCount:0 delegate:self];
        });
    }else{
        MJWeakSelf
        [QYCLA_DownloadTool qyFunc_downloadWithDownloadString:kstrForMat(KLocalUserDefault.vipModel.ornament_source_prefix,model.ornament_mp4_source) downloadPath:filepath compleHandler:^(NSURLResponse *response, NSURL *filePath, NSError *error) {
            if (error == nil) {
                dispatch_async(dispatch_get_main_queue(), ^{
                    [weakSelf.vapView playHWDMP4:filepath repeatCount:0 delegate:weakSelf];
                });
            }else{
                [Toast showTipsViewWithString:@"加载失败"];
                dispatch_async(dispatch_get_main_queue(), ^{
                    [weakSelf removeFromSuperviewMy];
                });
            }
        }];
    }

}

- (void)proessMount:(QYCLA_DecorationBaseModel *)model {
    return;
    NSString *imgKey = @"";
    NSString *index = @"0";
    if ([model.ornament_name containsString:@"骑士"]) {
        imgKey = kHMD("psd_1248");
        index = @"1";
    } else if ([model.ornament_name containsString:@"男爵"]) {
        imgKey = kHMD("psd_17");
        index = @"2";
    } else if ([model.ornament_name containsString:@"子爵"]) {
        imgKey = kHMD("psd_1319");
        index = @"3";
    } else if ([model.ornament_name containsString:@"伯爵"]) {
        imgKey = kHMD("psd_1602");
        index = @"4";
    } else if ([model.ornament_name containsString:@"侯爵"]) {
        imgKey = kHMD("psd_1857");
        index = @"5";
    } else if ([model.ornament_name containsString:@"公爵"]) {
        imgKey = kHMD("psd_2003");
        index = @"6";
    } else if ([model.ornament_name containsString:@"君王"]) {
        imgKey = kHMD("psd_2277");
        index = @"7";
    }
    [self.player setImage:[UIImage new] forKey:imgKey];
}

- (void)removeFromSuperviewMy{
    [self.vapView stopHWDMP4];
    [self.player stopAnimation];
    dispatch_async(dispatch_get_main_queue(), ^{
        [self removeFromSuperview];
    });
}

-(UIView *)preview_back{
    if (!_preview_back) {
        _preview_back = [[UIView alloc] initWithFrame:CGRectMake(0.0, 0.0, kWidth, kHeight)];
        _preview_back.backgroundColor = [[UIColor blackColor] colorWithAlphaComponent:0.5];
        _preview_back.userInteractionEnabled = YES;

        MJWeakSelf
        UITapGestureRecognizer *tap = [[UITapGestureRecognizer alloc] initWithActionBlock:^(id  _Nonnull sender) {
            [weakSelf removeFromSuperviewMy];
        }];
        [_preview_back addGestureRecognizer:tap];
    }
    return _preview_back;;
}

-(SVGAPlayer *)player{
    if (!_player) {
        _player = [[SVGAPlayer alloc] init];
        _player.frame = CGRectMake(0.0, 0.0, kWidth, kHeight);
        _player.userInteractionEnabled = YES;
        _player.delegate = self;
        
        _player.userInteractionEnabled = NO;
        _player.contentMode = UIViewContentModeScaleAspectFit;
        _player.loops = 1;
        _player.clearsAfterStop = YES;
    }
    return _player;
}

-(SVGAParser *)qyParm_parser{
    if (!_qyParm_parser) {
        _qyParm_parser = [SVGAParser new];
    }
    return _qyParm_parser;
}

-(QYCLA_BUserImageView *)avatarView{
    if (!_avatarView) {
        _avatarView = [QYCLA_BUserImageView new];
        _avatarView.contentMode = UIViewContentModeScaleAspectFit;
        [_avatarView qyFunc_setImageWithUrl:[QYCLA_UserDefaults qyFunc_getUserModel].user_avatar];
        _avatarView.size = CGSizeMake(kScaleWidth(60.0), kScaleWidth(60.0));
        [_avatarView qyFunc_cornerAllCornersWithCornerRadius:kScaleWidth(30.0)];
    }
    return _avatarView;
}

- (QGVAPWrapView *)vapView{
    if (!_vapView) {
        QGVAPWrapView *wrapView = [[QGVAPWrapView alloc]initWithFrame:CGRectMake(0,0, kWidth, kHeight)];;
        wrapView.contentMode = QGVAPWrapViewContentModeAspectFit;
//        wrapView.autoDestoryAfterFinish = false;
        [wrapView enableOldVersion:YES];
        wrapView.userInteractionEnabled = false;
        [self addSubview:wrapView];
        _vapView = wrapView;
    }
    return _vapView;
}

#pragma mark -- 播放流程



- (void)vapWrap_viewDidStartPlayMP4:(VAPView *)container{
    dispatch_async(dispatch_get_main_queue(), ^{
        self.vapView.hidden = false;
    });
}

/// 播放完成
- (void)vapWrap_viewDidFinishPlayMP4:(NSInteger)totalFrameCount view:(VAPView *)container{
    dispatch_async(dispatch_get_main_queue(), ^{
        self.vapView.hidden = true;
        [self removeFromSuperview];
    });
}

- (void)vapWrap_viewDidStopPlayMP4:(NSInteger)lastFrameIndex view:(VAPView *)container{
    //note:在子线程被调用
    dispatch_async(dispatch_get_main_queue(), ^{
        [self removeFromSuperview];
    });
}


- (void)vapWrap_viewDidFailPlayMP4:(NSError *)error{
    [self removeFromSuperviewMy];
}


@end
