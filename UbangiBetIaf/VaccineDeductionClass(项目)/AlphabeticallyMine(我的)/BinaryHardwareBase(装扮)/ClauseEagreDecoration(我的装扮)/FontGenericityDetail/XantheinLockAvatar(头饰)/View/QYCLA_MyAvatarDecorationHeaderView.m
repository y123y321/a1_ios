
#import "QYCLA_MyAvatarDecorationHeaderView.h"
#import "QYCLA_ImagePickerController.h"
#import <SVGAPlayer.h>
#import <SVGAParser.h>


@interface QYCLA_MyAvatarDecorationHeaderView ()
@property (nonatomic, strong) SVGAPlayer *player;
@property (nonatomic, strong) SVGAParser *qyParm_parser;

@property (nonatomic, weak) QYCLA_BUserBoxImageView *qyParm_decorationImageView;
@end

@implementation QYCLA_MyAvatarDecorationHeaderView

- (void)qyFunc_setUpView {
    [super qyFunc_setUpView];
    
    [self qyFunc_setTitle:@"头像装饰"];
    self.containerView.userInteractionEnabled = YES;
    [self.containerView addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(qyFunc_tap)]];
    
    UIImageView *qyParm_avatarImageView = [[UIImageView alloc] init];
    
    qyParm_avatarImageView.contentMode = UIViewContentModeScaleAspectFill;
    [self.containerView addSubview:qyParm_avatarImageView];
    self.qyParm_avatarImageView = qyParm_avatarImageView;
       
    [self.qyParm_avatarImageView qyFunc_setImageWithUrl:[QYCLA_UserDefaults qyFunc_getUserModel].user_avatar];
       
    QYCLA_BUserBoxImageView *qyParm_decorationImageView = [[QYCLA_BUserBoxImageView alloc] init];
    qyParm_decorationImageView.contentMode = UIViewContentModeScaleAspectFit;
    [self.containerView addSubview:qyParm_decorationImageView];
    self.qyParm_decorationImageView = qyParm_decorationImageView;
}

- (void)qyFunc_setViewDataWithModel:(QYCLA_MyDecorationBaseModel *)model {
    if (self.showSound == true) {
        self.qyParm_decorationImageView.hidden = YES;
        kWeakObj(self);
        if (![model.ornament_id isEqualToString:@"0"]) {




            [self.qyParm_parser parseWithURL:[NSURL URLWithString:model.ornament_source] completionBlock:^(SVGAVideoEntity * _Nullable videoItem) {
                kStrongObj(self);
                if (videoItem != nil) {
                    self.player.videoItem = videoItem;
                    [self.player startAnimation];
                }
            } failureBlock:^(NSError * _Nullable error) {
            }];
        }else{
            [self.qyParm_parser parseWithURL:[NSURL URLWithString:qyParm_MCOSVGA17] completionBlock:^(SVGAVideoEntity * _Nullable videoItem) {
                kStrongObj(self);
                if (videoItem != nil) {
                    self.player.videoItem = videoItem;
                    [self.player startAnimation];
                }
            } failureBlock:^(NSError * _Nonnull error) {
                
            }];
            
        }
        return;
    }
    
    
    if (model.ornament_id.isNotBlank && ![model.ornament_id isEqualToString:@"0"]) {




        
        self.qyParm_decorationImageView.hidden = NO;
        
        [self.qyParm_decorationImageView qyFunc_setImageWithUrl:model.ornament_source];
        
    }  else {
        self.qyParm_decorationImageView.hidden = YES;
    }
}

- (void)qyFunc_tap {
    
    QYCLA_ImagePickerController *pickerVC = (QYCLA_ImagePickerController *)[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor];
    
    [pickerVC qyFunc_showImagePickerControllerWithSuccessHandler:^(NSString * _Nonnull url, CGFloat imageWidth, CGFloat imageHeight) {
       
        [self eiliao_setUpdateAvatarWithUrl:url];
        
    }];
 
}

- (void)eiliao_setUpdateAvatarWithUrl:(NSString *)url {
    
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
     parameters[@"user_avatar"] = url;


    
    [QYCLA_CommonRequestManager qyFunc_userEditInfoWithParameters:parameters qySucHandler:^{
        
        [self.qyParm_avatarImageView qyFunc_setImageWithUrl:url];
        
        if (self.qyParm_updateAvatarHandler) {
            self.qyParm_updateAvatarHandler();
        }
        
    }];
    
}

- (void)layoutSubviews {
    [super layoutSubviews];
    

    
    CGFloat avatarImageViewW = kScaleWidth(65);
    CGFloat avatarImageViewH = kScaleWidth(65);
    CGFloat avatarImageViewX = (self.containerView.width - avatarImageViewH) * 0.5;;
    CGFloat avatarImageViewY = (self.containerView.height - avatarImageViewH) * 0.5;;
    self.qyParm_avatarImageView.frame = CGRectMake(avatarImageViewX, avatarImageViewY, avatarImageViewW, avatarImageViewH);
    [self.qyParm_avatarImageView qyFunc_cornerAllCornersWithCornerRadius:avatarImageViewH * 0.5];
    
    CGFloat scale = [QYCLA_UserDefaults qyFunc_getConfigModel].decorationAndAvatarScale;
    
    
    CGFloat playerW = avatarImageViewW * scale;
    CGFloat playerH = avatarImageViewH * scale;
    CGFloat playerX = (self.containerView.width - playerW) * 0.5;
    CGFloat playerY = (self.containerView.height - playerH) * 0.5;
    self.qyParm_decorationImageView.frame = CGRectMake(playerX, playerY, playerW, playerH);
   
    self.player.frame = self.qyParm_decorationImageView.frame;
}


- (SVGAPlayer *)player {
    
    if (!_player) {
        _player = [[SVGAPlayer alloc]initWithFrame:CGRectZero];
        [self.containerView insertSubview:_player atIndex:0];
    }
    return _player;
}

- (SVGAParser *)qyParm_parser {
    if (!_qyParm_parser) {
        _qyParm_parser = [[SVGAParser alloc] init];
    }
    return _qyParm_parser;
}

@end
