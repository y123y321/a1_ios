//
//  QYCLA_BkCardCell.m
//  QYPUCT
//
//  Created by wqw on 2022/3/25.
//  Copyright © 2022 xuegao. All rights reserved.
//

#import "QYCLA_BkCardCell.h"
#import "QYCLA_YZESkillSharingVoiceView.h"
#import "WHC_AutoLayout.h"

#import "QYCLA_BeckoningModel.h"

#import "QYCLA_SVGPas.h"
#import "QYCLA_CZHAvRelationTool.h"
#import "QYCLA_BeckoningCallView.h"

@interface QYCLA_BkCardCell()

@property(nonatomic, strong) SDAnimatedImageView *contentImg;
@property(nonatomic, strong) UILabel *titleLab;
@property(nonatomic, strong) UILabel *dayLab;

@property(nonatomic, strong) SDAnimatedImageView *boderImg;
@property(nonatomic, strong) SDAnimatedImageView *titleImg;

@property(nonatomic, strong) QYCLA_YZESkillSharingVoiceView *voiceImg;

@property(nonatomic, strong) SVGAPlayer *svgPlay;

@property(nonatomic, strong) UIImageView *yhImgView;
@property(nonatomic, strong) UILabel *yhLab;

@end

@implementation QYCLA_BkCardCell



- (instancetype)initWithFrame:(CGRect)frame
{
    self = [super initWithFrame:frame];
    if (self) {
        [self setupView];
    }
    return self;
}


- (void)ksetConfigModel:(QYCLA_XdlmCardConfigModel *)model2 {
    QYCLA_XdlmCardPirceModel *model = model2.price[self.isXdlm?0:1];

    NSMutableAttributedString *str = [QYCLA_YZEGlobalTool qyFunc_markString:[NSString stringWithFormat:@"%@%@",model.price, kCoinNameTechnician] color:kColor(0xFDFF9F) font:kGlobelRegularFont(10)];
    
    if (!model.discounts_date.isNotBlank || [model.discounts_date isEqualToString:@"0"]) {
        self.dayLab.text = @"";
        self.yhImgView.hidden = true;
        
    }else{
        [str addAttribute:NSStrikethroughStyleAttributeName value:@(NSUnderlinePatternSolid | NSUnderlineStyleSingle) range:NSMakeRange(0, str.length)];


        if ([model.discounts_date containsString:@"."]) {
            self.dayLab.text = kstrForMat(@"限时半价：", model.discounts_date);
        }else{
            self.dayLab.text = kstrForMat(@"新人半价：", [model.discounts_date qyFunc_returnDateFromTimeStampByDateFormat:@"HH:mm:ss"]);
            
//            self.callTimer = [YYTimer timerWithTimeInterval:1 target:self selector:@selector(updateCallDuration) repeats:true];
        }
        
        
        NSString *topstr = @"新人半价\n";
        if ([model.discounts_date containsString:@"."]) {
            topstr = @"首周半价\n";
        }
        NSMutableAttributedString *att1 = [QYCLA_YZEGlobalTool qyFunc_markString:topstr color:kColor(0xFD6292) font:kGlobelRegularFont(9)];
        [att1 appendAttributedString:[QYCLA_YZEGlobalTool qyFunc_markString:[NSString stringWithFormat:@"%@%@",model.discounts_price,kCoinNameTechnician] color:kColor(0xFD6292) font:kGlobelMediumFont(12)]];

        att1.yy_alignment = NSTextAlignmentCenter;
        att1.yy_lineSpacing = 0;
        self.yhLab.attributedText = att1;
        self.yhImgView.hidden = false;
    }
    self.titleLab.attributedText = str;
}

- (void)ksetDataModel:(QYCLA_XdlmCardModel *)model{

    [self.contentImg qyFunc_setImageWithUrl:model.heartbeat_card_img];
    [self.titleImg qyFunc_setImageWithUrl:model.heartbeat_card_sound_img];
//    self.titleLab.text = model.heartbeat_card_word;
    if (!self.isHome) {
        [self.voiceImg qyFunc_setViewDataWithVoiceUrl:model.heartbeat_card_audio voiceDuration:model.heartbeat_card_duration isPlaying:model.isSelect];
    }else{
        self.voiceImg.hidden = true;
    }
    self.isSelect = model.isSelect;
    
}

- (void)setIsXdlm:(BOOL)isXdlm{
    _isXdlm = isXdlm;
//    [self.voiceImg changeBG:isXdlm];
    
    if (!self.isXdlm) {
        self.boderImg.layer.borderWidth = 2;
    }else{
        self.boderImg.layer.borderWidth = 0;
    }

    
//    [UIView transitionWithView:self.boderImg duration:0.1 options:UIViewAnimationOptionTransitionCrossDissolve animations:^{
//        self.boderImg.image = !isXdlm?kIMAGEMake(@"zalm_bk"):[UIImage new];
//    } completion:nil];
}

- (void)setIsSelect:(BOOL)isSelect{
    if (isSelect) {
        [QYCLA_CZHAvRelationTool czh_stopAudio];
        if (_isSelect != isSelect) {
            dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(1 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
                for (UIView *subView in [UIApplication sharedApplication].keyWindow.subviews) {
                    if ([subView isKindOfClass:[QYCLA_BeckoningCallView class]]) {
                        return;;
                    }
                }
                [self.voiceImg qyFunc_playVoice];
            });
        }else{
            [self changeVoice];
        }
//        NSLog(@"111111111");
    }else{
        [self changeVoice];
    }

    _isSelect = isSelect;
//    NSLog(@"1122222222");

}

- (void)changeVoice {
    [self.voiceImg qyFunc_showVoicePlayingStatus:false];
}

//- (void)ksetSelect:(BOOL)select{
//    if (self.isXdlm) {
//        self.contentImg.layer.borderWidth = select?2:0;
//    }else{
//        [UIView transitionWithView:self.boderImg duration:0.2 options:UIViewAnimationOptionTransitionCrossDissolve animations:^{
//            self.boderImg.image = select?kIMAGEMake(@"zalm_bk"):[UIImage new];
//        } completion:nil];
//    }
//}


- (void)setupView {
    UIImageView *shadowImg = [[UIImageView alloc]initWithImage:[UIImage imageWithGradualChangingColor:^(QQGradualChangingColor *graColor) {
        graColor.fromColor = kRGBColor(0x000000, 0);
        graColor.toColor = kRGBColor(0x000000, 0.6);
        graColor.type = QQGradualChangeTypeUpToDown;
    } size:CGSizeMake(kScaleWidth(310), kScaleWidth(160)) cornerRadius:QQRadiusMake(0, 0, kScaleWidth(20), kScaleWidth(20))]];
//    shadowImg.contentMode = UIViewContentModeScaleToFill;
  

    [self.contentView addSubview:self.contentImg];
    [self.contentImg addSubview:shadowImg];
    [self.contentView addSubview:self.boderImg];
    [self.contentView addSubview:self.titleImg];
    [self.contentView addSubview:self.svgPlay];
    [self.contentView addSubview:self.titleLab];
    [self.contentView addSubview:self.dayLab];

    [self.contentView addSubview:self.yhImgView];
    [self.yhImgView addSubview:self.yhLab];
    self.yhImgView.hidden = true;
    
    MJWeakSelf
    [KKPSVG playByName2:@"call_matchb" completionBlock:^(SVGAVideoEntity * _Nullable videoItem) {
        weakSelf.svgPlay.videoItem = videoItem;
        [weakSelf.svgPlay startAnimation];
    }];
    

    
    QYCLA_YZESkillSharingVoiceView *voiceImg = [[QYCLA_YZESkillSharingVoiceView alloc]initWithFrame5:CGRectMake(kScaleWidth(20), kScaleWidth(372), kScaleWidth(86), kScaleWidth(24))];
    [self.contentView addSubview:voiceImg];
    self.voiceImg = voiceImg;
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.02 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        voiceImg.mj_y = self.titleImg.whc_maxY + 5;
    });
    
//    self.contentImg = [uiim]
    [self.contentImg whc_AutoSize:0 top:0 right:0 bottom:0];
    self.contentImg.layer.masksToBounds = true;
    self.contentImg.layer.cornerRadius = kScaleWidth(20);

    
    self.boderImg.layer.borderColor = kColor(0xFF83A9).CGColor;
    self.boderImg.layer.cornerRadius = kScaleWidth(20);

    
    
    [self.boderImg whc_AutoSize:0 top:0 right:0 bottom:0];
    
    shadowImg.whc_BottomSpace(0).whc_LeftSpace(0).whc_RightSpace(0).whc_Height(kScaleWidth(160));
    self.titleImg.whc_Size(kScaleWidth(190), kScaleWidth(44)).whc_LeftSpace(kScaleWidth(6)).whc_BottomSpace(kScaleWidth(50));
    self.dayLab.whc_LeftSpaceEqualView(voiceImg).whc_BottomSpaceToView(-5, self.titleImg);
    self.svgPlay.whc_Size(kScaleWidth(87), kScaleWidth(133)).whc_RightSpace(kScaleWidth(13)).whc_BottomSpace(kScaleWidth(13));
    
    
    self.titleLab.whc_CenterXToView(0, self.svgPlay).whc_BottomSpaceEqualViewOffset(self.svgPlay, kScaleWidth(16));
//    self.titleLab.whc_LeftSpace(kMargin16).whc_BottomSpace(kScaleWidth(18));

    self.yhImgView.whc_Size(kScaleWidth(74), kScaleWidth(34)).whc_RightSpace(kScaleWidth(86)).whc_BottomSpace(kScaleWidth(20));
    self.yhLab.whc_TopSpace(2).whc_CenterX(-kScaleWidth(4));
}

- (void)touchM {
    if (self.clickMatch) {
        self.clickMatch();
    }
}

- (SVGAPlayer *)svgPlay{
    if (!_svgPlay) {
        SVGAPlayer *svgp = [SVGAPlayer new];
        svgp.loops = 0;
        svgp.userInteractionEnabled = true;
        [svgp addGestureRecognizer:[[UITapGestureRecognizer alloc]initWithTarget:self action:@selector(touchM)]];
        _svgPlay = svgp;
    }
    return _svgPlay;
}


- (SDAnimatedImageView *)contentImg{
    if (!_contentImg) {
        _contentImg = [SDAnimatedImageView new];
        _contentImg.contentMode = UIViewContentModeScaleAspectFill;
    }
    return _contentImg;
}

- (SDAnimatedImageView *)boderImg{
    if (!_boderImg) {
        _boderImg = [SDAnimatedImageView new];
    }
    return _boderImg;
}

- (SDAnimatedImageView *)titleImg{
    if (!_titleImg) {
        _titleImg = [SDAnimatedImageView new];
    }
    return _titleImg;
}

- (UILabel *)titleLab{
    if (!_titleLab) {
        _titleLab = [UILabel newLabByColor:kColor(0xFDFF9F) font:kGlobelRegularFont(10)];
    }
    return _titleLab;
}

- (UILabel *)dayLab{
    if (!_dayLab) {
        _dayLab = [UILabel newLabByColor:kWhiteColor font:kGlobelRegularFont(10)];
    }
    return _dayLab;
}


- (UIImageView *)yhImgView{
    if (!_yhImgView) {
        UIImageView *img = [UIImageView qyFunc_markImageByName:@"xddxh_yhtips"];
        _yhImgView = img;
    }
    return _yhImgView;
}

- (UILabel *)yhLab{
    if (!_yhLab) {
        _yhLab = [UILabel new];
        _yhLab.numberOfLines = 0;
    }
    return _yhLab;
}



@end
