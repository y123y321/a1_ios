
#import "QYCLA_AvatarDecorationPreviewView.h"
#import "QYCLA_NobilityAvatarDecorationController.h"
#import "WHC_AutoLayout.h"
#import <SVGAPlayer.h>
#import <SVGAParser.h>

@interface QYCLA_AvatarDecorationPreviewView()
@property (nonatomic, strong) SVGAPlayer *player;
@property (nonatomic, strong) SVGAParser *qyParm_parser;

@property (nonatomic, weak) QYCLA_BUserBoxImageView *qyParm_titleImgView;

@end

@implementation QYCLA_AvatarDecorationPreviewView
@synthesize qyParm_isIntegral = _qyParm_isIntegral;
- (void)qyFunc_setUpView {
    [super qyFunc_setUpView];
    
    QYCLA_BUserBoxImageView *qyParm_decorationImageView = [[QYCLA_BUserBoxImageView alloc] init];
    qyParm_decorationImageView.contentMode = UIViewContentModeScaleAspectFit;
    [self.containerView addSubview:qyParm_decorationImageView];
    self.qyParm_titleImgView = qyParm_decorationImageView;
    self.qyParm_titleImgView.hidden = true;
    qyParm_decorationImageView.whc_Size(kScaleWidth(136), kScaleWidth(36)).whc_Center(0, 0);
    
    
}




- (void)qyFunc_previewWithModel:(QYCLA_DecorationBaseModel *)model {
    [super qyFunc_previewWithModel:model];
    self.qyParm_avatarImageView.hidden = true;
    self.qyParm_decorationImageView.hidden = true;
    if ([model.ornament_buy_category isEqualToString:kHMD("score")]) {


        
        if ([model.ornament_effective_day integerValue] < 0) {
            [self.qyParm_operationButton setTitle:[NSString stringWithFormat:@"%@积分（永久）", model.ornament_sale_score] forState:UIControlStateNormal];
        } else {
            [self.qyParm_operationButton setTitle:[NSString stringWithFormat:@"%@积分（%@天）", model.ornament_sale_score, model.ornament_effective_day] forState:UIControlStateNormal];
        }
        
    } else if ([model.ornament_buy_category isEqualToString:kHMD("coin")]){


        
        [self.qyParm_operationButton setImage:kLitCoinImage forState:UIControlStateNormal];

        [self.qyParm_operationButton setImageEdgeInsets:UIEdgeInsetsMake(0, -3, 0, 0)];
        [self.qyParm_operationButton setTitleEdgeInsets:UIEdgeInsetsMake(0, 3, 0, 0)];
        
        if ([model.ornament_effective_day integerValue] < 0) {
            [self.qyParm_operationButton setTitle:[NSString stringWithFormat:@"%@（永久）", model.ornament_sale_coin] forState:UIControlStateNormal];
        } else {
            [self.qyParm_operationButton setTitle:[NSString stringWithFormat:@"%@（%@天）", model.ornament_sale_coin, model.ornament_effective_day] forState:UIControlStateNormal];
        }
    } else {
        if ([model.ornament_effective_day integerValue] < 0) {
            [self.qyParm_operationButton setTitle:[NSString stringWithFormat:@"%@（永久）", model.ornament_subtitle] forState:UIControlStateNormal];
        } else {
            [self.qyParm_operationButton setTitle:[NSString stringWithFormat:@"%@（%@天）", model.ornament_subtitle, model.ornament_effective_day] forState:UIControlStateNormal];
        }
    }
    
    if (model.ornament_source != nil) {
        
        kWeakObj(self);
        [self.qyParm_parser parseWithURL:[NSURL URLWithString:model.ornament_source] completionBlock:^(SVGAVideoEntity * _Nullable videoItem) {
            kStrongObj(self);
            if (videoItem != nil) {
                self.player.videoItem = videoItem;
                [self.player startAnimation];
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
                
                NSString *stringName = [NSString stringWithFormat:@"jw_%@",index];
                
                if (imgKey.isNotBlank) {
                    [self.player setImage:[UIImage new] forKey:imgKey];
                }
                
                NSMutableAttributedString *qyParm_nikeName = [[NSMutableAttributedString alloc] init];
                [qyParm_nikeName yy_appendString:[QYCLA_UserDefaults qyFunc_getUserModel].user_nickname];
                qyParm_nikeName.yy_font = kGlobelMediumFont(24);
                qyParm_nikeName.yy_color = kColor(0xffffff);
                
                dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.1 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
                    [self.player setAttributedText:qyParm_nikeName forKey:kHMD("psd_45")];

                });
                
            }
        } failureBlock:^(NSError * _Nullable error) {
        }];
    }
}

- (void)qyFunc_previewWithModel:(QYCLA_DecorationBaseModel *)model :(NSString *)category{
    [self qyFunc_previewWithModel:model];
    self.qyParm_avatarImageView.hidden = false;
    self.qyParm_decorationImageView.hidden = false;
    
    if ([category isEqualToString:kHMD("activity_off_list")]) {

        self.qyParm_operationButton.qyParm_gradientType = YZEGradientTypeLeftToRight;
        self.qyParm_operationButton.qyParm_gradientColorArrays = @[kColor(0xA6A6A6), kColor(0xA6A6A6)];
        
        
        [self.qyParm_operationButton setTitle:@"已结束" forState:UIControlStateNormal];
    }else if ([category isEqualToString:kHMD("activity_on_list")]){

        [self.qyParm_operationButton setTitle:@"去参与" forState:UIControlStateNormal];
    }
    if (self.category == YZENobilityEntrance) {
        self.qyParm_avatarImageView.hidden = true;
    }else if (self.category == YZENobilitySound){
        self.qyParm_decorationImageView.hidden = true;
        if (model.ornament_source != nil) {
            kWeakObj(self);
            [self.qyParm_parser parseWithURL:[NSURL URLWithString:model.ornament_source] completionBlock:^(SVGAVideoEntity * _Nullable videoItem) {
                kStrongObj(self);
                if (videoItem != nil) {
                    self.player.videoItem = videoItem;
                    [self.player startAnimation];
                }
            } failureBlock:^(NSError * _Nullable error) {
            }];
        }
    } else if (self.category == YZENobilityTitle) {
        self.qyParm_avatarImageView.hidden = true;
        self.qyParm_decorationImageView.hidden = true;
        self.player.hidden = true;
        self.qyParm_titleImgView.hidden = false;
        [self.qyParm_titleImgView qyFunc_setImageWithUrl:model.ornament_source];
    }
}




- (void)qyFunc_operation {
    
    if ([self.model.ornament_buy_category isEqualToString:kHMD("nobility")]) {

        [Toast showTipsViewWithString:[NSString stringWithFormat:@"爵位等级为%@即可佩戴哦～",[self.model.ornament_subtitle substringWithRange:NSMakeRange(0, [self.model.ornament_subtitle length] - 2)]]];
        return;
    }else if ([self.model.ornament_buy_category isEqualToString:kHMD("activity")]){

        if ([self.qyParm_operationButton.titleLabel.text isEqualToString:@"已结束"]) {
            return;
        }
        [self qyFunc_hideView];
        if (self.qyParm_pushHandler) {
            self.qyParm_pushHandler();
        }
        return;
    }
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    parameters[kHMD("ornament_id")] = self.model.ornament_id;

    
    [QYCLA_CommonRequestManager qyFunc_buyDecorationWithParameters:parameters qySucHandler:^(BOOL needUpdate){
        [self qyFunc_hideView];
        
        if (self.category == YZENobilityAvatar) {
            QYCLA_UserModel *qyParm_userModel = [QYCLA_UserDefaults qyFunc_getUserModel];
            qyParm_userModel.user_frame_source = self.model.ornament_source;
            [QYCLA_UserDefaults qyFunc_storeUserModel:qyParm_userModel];
        }
        
        if (needUpdate == YES) {
            [QYCLA_MGJRouter openURL:qyParm_MCOBuyAvatarDecorationSuccessRouter];
        }
        
        
        if (self.qyParm_oprationHandler) {
            self.qyParm_oprationHandler();
        }
    }];
}


- (void)layoutSubviews{
    [super layoutSubviews];
    
    if (self.category == YZENobilitySound) {
        self.player.frame = self.qyParm_decorationImageView.frame;
    } else if (self.category == YZENobilityEntrance) {
        
        self.player.frame = CGRectMake(0, (self.containerView.height - 80) * 0.5, self.containerView.width, 80);
    } else {
        
        if ([self.model.ornament_buy_category isEqualToString:kHMD("nobility")]) {

            self.player.frame = CGRectMake(0, 30, self.containerView.width, 100);
        } else {
            self.player.frame = CGRectMake(self.containerView.width/2 * 0.5, 0, self.containerView.width/2, self.containerView.height/2);
        }
        
    }
}


- (SVGAPlayer *)player {
    
    if (!_player) {
        _player = [[SVGAPlayer alloc]initWithFrame:self.qyParm_decorationImageView.bounds];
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
