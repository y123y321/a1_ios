//
//  QYCLA_BeckoningCallMidView.m
//  QYPUCT
//
//  Created by wqw on 2022/3/30.
//  Copyright © 2022 xuegao. All rights reserved.
//

#import "QYCLA_BeckoningCallMidView.h"
#import "QYCLA_SVGPas.h"
#import "WHC_AutoLayout.h"

#import "QYCLA_BeckoningVM.h"
#import "QYCLA_BkButtonView.h"
#import "QYCLA_SPButton.h"

@interface QYCLA_BeckoningCallMidView()<SVGAPlayerDelegate>

@property(nonatomic, strong) UIImageView *topImage;


@property(nonatomic, strong) UIView *topNoticeView;


@property(nonatomic, strong) UIView *leftUView;
@property(nonatomic, strong) UIView *rightUView;


@property(nonatomic, strong) SVGAPlayer *topSVG;
@property(nonatomic, strong) SVGAPlayer *centSVG;
@property(nonatomic, strong) SVGAPlayer *botSVG;


@property(nonatomic, strong) UILabel *nameLab;
@property(nonatomic, strong) UILabel *mintimeLab;
@property(nonatomic, strong) UILabel *topLab;

@property(nonatomic, assign) BOOL isSucc;


@property(nonatomic, strong) UIView *bottmView1;
@property(nonatomic, strong) UIView *bottmView2;

@property(nonatomic, strong) QYCLA_BkButtonView *leftBtn;
@property(nonatomic, strong) QYCLA_BkButtonView *rightBtn;
@property(nonatomic, strong) QYCLA_BkButtonView *centBtn;

@end



@implementation QYCLA_BeckoningCallMidView

- (instancetype)init
{
    self = [super init];
    if (self) {
        [self setupView];
    }
    return self;
}


- (void)ksetTopTime1:(NSInteger)time{
//    NSString *str = @"";
//    NSInteger idx = time % 3;
//    for (NSInteger i = 0; i < 4; i++) {
//        str = [str stringByAppendingString:i>idx?@".":@" "];
//    }
    
    if (time <= 0) {
        self.topLab.text = @"";
        return;;
    }
    
    NSMutableAttributedString *attr = [QYCLA_YZEGlobalTool qyFunc_markString:kstrForMat(@"正在呼叫对方", @"...") color:kWhiteColor font:kGlobelSemiboldFont(18)];
    
    [attr appendAttributedString:[QYCLA_YZEGlobalTool qyFunc_markString:[NSString stringWithFormat:@"\n%@s",@(time).stringValue] color:kWhiteColor font:kHelveticaFont(18)]];
    attr.yy_lineSpacing = 8;
    attr.yy_alignment = NSTextAlignmentCenter;

    self.topLab.attributedText = attr;
    
}

- (void)ksetTopStr:(NSString *)str{
    NSMutableAttributedString *attr = [QYCLA_YZEGlobalTool qyFunc_markString:str color:kWhiteColor font:kGlobelSemiboldFont(18)];
    attr.yy_alignment = NSTextAlignmentCenter;
    self.topLab.attributedText = attr;
    if (self.mintimeLab.text.length > 0) {
        self.mintimeLab.text = @"";
    }
}

- (void)ksetTopStr2:(NSString *)str{
    if (self.mintimeLab.text.length > 0) {
        self.mintimeLab.text = @"";
    }
    
    NSArray *arr1 = [str componentsSeparatedByString:@"\n"];
    
    NSMutableAttributedString *attr = [QYCLA_YZEGlobalTool qyFunc_markString:arr1[0] color:kWhiteColor font:kGlobelSemiboldFont(18)];
    if (arr1.count > 1) {
        [attr yy_appendString:@"\n"];
        [attr appendAttributedString:[QYCLA_YZEGlobalTool qyFunc_markString:arr1[1] color:[kWhiteColor colorWithAlphaComponent:0.7] font:kGlobelRegularFont(14)]];
    }
    
    attr.yy_lineSpacing = 14;
    attr.yy_alignment = NSTextAlignmentCenter;
    self.topLab.attributedText = attr;
}


- (void)setUserModel:(QYCLA_UserModel *)userModel{
    _userModel = userModel;

    [self.centSVG stopAnimation];

    self.centSVG.loops = 1;
    self.centSVG.clearsAfterStop = false;
    [self playCentSvg];
    
//    if (self.centSVG.loops != 1) {
//    }

    self.isSucc = true;
    self.topLab.text = @"正在连接...";
    
    
    self.nameLab.textColor = [userModel.user_gender isEqualToString:kFemale]?kColor(0xFF92A8):kColor(0x6CACFF);
    UIImageView *bgim = [self.rightUView viewWithTag:2134];
    [bgim setImage:kIMAGEMake([userModel.user_gender isEqualToString:kMale]?@"xddxh_sex1":@"xddxh_sex2")];
    

}


- (void)ksetCallinTime:(NSInteger)time{
    if (self.topLab.text.length > 0) {
        self.topLab.text = @"";
    }

    int t = (int)time;
    int hour = t / 3600;
    int m = (t - hour * 3600) / 60;
    int s = t - hour * 3600 - m * 60;
    
    
    
    NSString *time2 =[NSString stringWithFormat:
                      @"00:%.2i", s];

    if (hour > 0) {
        time2 = [NSString stringWithFormat:
                 @"%.2i:%.2i:%.2i", hour, m, s];
    } else if(m > 0) {
        time2 = [NSString stringWithFormat:
                 @"%.2i:%.2i", m, s];
    } else {
    }

    self.mintimeLab.text = kstrForMat(@"剩余通话时长 ", time2);

}


- (void)setXdlmState:(XDLMState)xdlmState{
    _xdlmState = xdlmState;
    [self showBottomView2];

    switch (xdlmState) {
        case XDLMStateWait2:
            self.leftBtn.hidden = self.rightBtn.hidden = false;
            self.leftBtn.isJsfw = true;
            
            self.rightBtn.btnType = xdlmTypeJxdd;
            [self.rightBtn ksetContent:kstrForMat(@(self.configModel.match_countdown2).stringValue, @"s")];
            
            [self ksetTopStr:@"小耳朵好像不在状态～"];
            break;
        case XDLMStateJXDD:
            self.centBtn.hidden = false;
            self.centBtn.btnType = xdlmTypeXzlk;
            [self.centSVG stopAnimation];
            
            [self ksetTopStr2:@"小耳朵好像不在状态～\n选择别的小耳朵试试吧"];
            break;
        case XDLMStateCallinEnd:
            if (self.isBoss) {
                self.leftBtn.hidden = self.rightBtn.hidden = false;
                self.leftBtn.isJsfw = true;
                
                self.rightBtn.btnType = xdlmTypeJxth;
                [self.rightBtn ksetContent:[self returnNPrice]];
                
                [self ksetTopStr2:@"通话结束～\n觉得TA还不错的话可以继续下单增加通话时长哦～"];
            }else{
                self.centBtn.hidden = false;
                self.centBtn.btnType = xdlmTypeXzlk;
                
                [self ksetTopStr2:@"通话结束～\n"];
                
                dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(2 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
                    UIImageView *img = [UIImageView qyFunc_markImageByName:@"xddxh_xdts"];
                    [self addSubview:img];
                    img.whc_Size(kScaleWidth(182), kScaleWidth(122)).whc_LeftSpace(0).whc_TopSpaceToView(kScaleWidth(108), self.nameLab);
                    img.alpha = 0;
                    [UIView animateWithDuration:0.5 animations:^{
                        img.alpha = 1;
                    }];
                    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(3 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
                        [UIView animateWithDuration:0.5 animations:^{
                            img.alpha = 0;
                        }];
                    });
                });
            }
            break;
        case XDLMStateCallinEndChange:
            self.centBtn.hidden = false;
            self.centBtn.btnType = xdlmTypeXzlk;
            self.mintimeLab.text = @"很遗憾老板在90s规定时间内可以使用【换一次】的权利但是别灰心，你是最好的，继续加油";
            break;
        case XDLMStateCallinEndAct:
            self.leftBtn.hidden = self.rightBtn.hidden = false;
            
            self.rightBtn.btnType = xdlmTypeSl;
            self.leftBtn.isJsfw = false;
            
            [self ksetTopStr2:@"通话中断…\n好像出现了一些问题打断了通话，去找TA聊聊吧～"];
            
            break;
        default:
            break;
    }
}

- (void)ksetLeftTime:(NSInteger)time{
    if (self.isBoss) {
        [self.leftBtn ksetContent:[NSString stringWithFormat:@"（%@s后自动结束）",@(time).stringValue]];
    }else{
        [self.centBtn ksetContent:[NSString stringWithFormat:@"%@s",@(time).stringValue]];
    }
}

- (void)showBottomView1 {
    self.bottmView1.hidden = false;
    self.bottmView2.alpha = 0;
    
    for (UIButton *view in self.bottmView1.subviews) {
        if (view.selected) {
            [self touchBtn:view];
        }
    }
    
}

- (void)showBottomView2 {
    self.bottmView1.hidden = self.leftBtn.hidden = self.rightBtn.hidden = self.centBtn.hidden = true;;
    [UIView animateWithDuration:0.2 animations:^{
        self.bottmView2.alpha = 1;
    }];
}


- (void)animEnd {
    self.topNoticeView.hidden = false;
    
    self.botSVG.hidden = self.centSVG.hidden = true;
    self.nameLab.text = self.userModel.user_nickname;

    [UIView animateWithDuration:0.3 animations:^{
        self.leftUView.alpha = 0;
        self.rightUView.whc_RightSpace(kScaleWidth(122));

        [self layoutIfNeeded];
    }completion:^(BOOL finished) {
        if (self.sucAnimComp) {
            self.sucAnimComp();
        }
    }];

}


- (void)setIsXdlm:(BOOL)isXdlm{
    _isXdlm = isXdlm;
    self.topImage.image = kIMAGEMake(isXdlm?@"xddxh_top1":@"xddxh_top2");
    
    [self.bottmView2 addSubview:self.leftBtn];
    self.leftBtn.whc_Size(kScaleWidth(144), kScaleWidth(50)).whc_LeftSpace(kScaleWidth(29)).whc_CenterY(0);

    [self.bottmView2 addSubview:self.rightBtn];
    self.rightBtn.whc_SizeEqualView(self.leftBtn).whc_RightSpace(kScaleWidth(29)).whc_CenterY(0);

    [self.bottmView2 addSubview:self.centBtn];
    self.centBtn.whc_Size(kScaleWidth(210), kScaleWidth(50)).whc_Center(0, 0);
    
    [self.bottmView2.subviews enumerateObjectsUsingBlock:^(__kindof UIView * _Nonnull obj, NSUInteger idx, BOOL * _Nonnull stop) {
        obj.hidden = true;
    }];

}





- (void)showSucAnim {
    self.topLab.text = @"";
    
    MJWeakSelf
    
    [KKPSVG playByName2:@"callin_suc2" completionBlock:^(SVGAVideoEntity * _Nullable videoItem) {
        weakSelf.topSVG.videoItem = videoItem;
        [weakSelf.topSVG startAnimation];
    }];

    [KKPSVG playByName2:@"callin_suc" completionBlock:^(SVGAVideoEntity * _Nullable videoItem) {
        weakSelf.botSVG.videoItem = videoItem;
        [weakSelf.botSVG startAnimation];
    }];
    
//
    
    SVGAPlayer *topSvg = [self.rightUView viewWithTag:5];
    QYCLA_BUserImageView *usermg = [self.rightUView viewWithTag:6];
    usermg.contentMode = UIViewContentModeScaleAspectFill;

    [usermg qyFunc_setImageWithUrl:self.userModel.user_avatar];
    [UIView animateWithDuration:0.6 animations:^{
        topSvg.alpha = 0;
        usermg.whc_SizeWH(kScaleWidth(100));
        
        self.leftUView.whc_LeftSpace(kScaleWidth(75));
        self.rightUView.whc_RightSpace(kScaleWidth(75));

        [self layoutIfNeeded];
    }completion:^(BOOL finished) {
        [topSvg stopAnimation];
    }];
}


- (void)svgaPlayerDidFinishedAnimation:(SVGAPlayer *)player{
    if (player == self.centSVG) {
        kLog(@"111111111");
    }else if (player == self.topSVG) {
        [self animEnd];
        kLog(@"1112222222");
    }
}


- (void)svgaPlayerDidAnimatedToPercentage:(CGFloat)percentage{
    if (self.isSucc) {
        if (percentage > 0.3 && percentage < 0.4) {
            kLog(@"----------------%lf",percentage);
            
            self.isSucc = false;
            [self showSucAnim];
        }
    }
}


- (void)playCentSvg {
    MJWeakSelf
    [KKPSVG playByName2:@"callin_ct" completionBlock:^(SVGAVideoEntity * _Nullable videoItem) {
        weakSelf.centSVG.videoItem = videoItem;
        [weakSelf.centSVG startAnimation];
    }];
}

- (void)resetView {

    
    self.rightUView.whc_RightSpace(kScaleWidth(35));
    self.leftUView.whc_LeftSpace(kScaleWidth(35));

    
    SVGAPlayer *topSvg = [self.rightUView viewWithTag:5];
    QYCLA_BUserImageView *usermg = [self.rightUView viewWithTag:6];
    usermg.contentMode = UIViewContentModeScaleAspectFill;

    usermg.image = [UIImage new];
    topSvg.whc_SizeWH(kScaleWidth(130));
    usermg.whc_SizeWH(0);
    topSvg.alpha = 1;
    
    [topSvg startAnimation];
    
    self.centSVG.hidden = false;
    self.centSVG.loops = 0;
    [self playCentSvg];
    
    self.leftUView.alpha = 1;

    self.nameLab.text = @"";
    self.mintimeLab.text = @"";
    self.topLab.text = @"";
    
    self.topNoticeView.hidden = true;
}


#pragma mark - init视图
- (void)setupView {

    
    UIImageView *topImg = [UIImageView qyFunc_markImageByName:@"xddxh_top1"];
    [self addSubview:topImg];
    self.topImage = topImg;
    topImg.whc_Size(kScaleWidth(98), kScaleWidth(29)).whc_CenterX(0).whc_TopSpace(kScaleWidth(18)+kStatusBarHeight);
    
    UILabel *la23232 = self.topNoticeView.subviews[0];
    [self addSubview:self.topNoticeView];
    self.topNoticeView.whc_Width(kScaleWidth(318)).whc_CenterX(0).whc_TopSpaceToView(kScaleWidth(23), topImg).whc_BottomSpaceEqualViewOffset(la23232, -kScaleWidth(12));

    [self addSubview:self.topSVG];
    self.topSVG.whc_Size(kScaleWidth(108), kScaleWidth(157)).whc_CenterX(0).whc_TopSpaceToView(0, topImg);
    
    
    [self addSubview:self.centSVG];
    self.centSVG.whc_Size(kWidth, kScaleWidth(100)).whc_CenterX(0).whc_TopSpaceToView(kScaleWidth(20), self.topSVG);
    
    [self playCentSvg];

    
    [self addSubview:self.botSVG];
    self.botSVG.whc_Size(kScaleWidth(164), kScaleWidth(40)).whc_CenterX(0).whc_TopSpaceToView(0, self.centSVG);

    [self addSubview:self.rightUView];
    [self addSubview:self.leftUView];
    
    self.rightUView.whc_SizeWH(kScaleWidth(130)).whc_RightSpace(kScaleWidth(35)).whc_TopSpaceToView(kScaleWidth(88), self.topImage);
    self.leftUView.whc_LeftSpace(kScaleWidth(35)).whc_TopSpaceEqualView(self.rightUView).whc_SizeEqualView(self.rightUView);
    
    
    
    
    UIView *botmmView2 = [UIView new];
    [self addSubview:botmmView2];
    botmmView2.alpha = 0;
    self.bottmView2 = botmmView2;
    
    
    UIView *botmmView = [UIView new];
    [self addSubview:botmmView];
    botmmView.whc_BottomSpace(kScaleWidth(40)).whc_LeftSpace(0).whc_RightSpace(0).whc_Height(kScaleWidth(110));
    self.bottmView1 = botmmView;
    
    
    botmmView2.whc_CenterToView(CGPointZero, botmmView).whc_SizeEqualView(botmmView);

    
    NSArray *qyParm_cofigArr = @[@{@"img" : @"xddxh_jy01",@"selectImg":@"vioce_icon_silence", @"desc" : @"静音",@"seleted":@"静音"},@{@"img" : @"icon_code", @"desc" : @"挂断"},@{@"img" : @"xddxh_mt01",@"selectImg" : @"vioce_icon_speaker", @"desc" : @"免提",@"seleted":@"免提"}];
    
    [qyParm_cofigArr enumerateObjectsUsingBlock:^(NSDictionary *obj, NSUInteger idx, BOOL * _Nonnull stop) {
        QYCLA_SPButton *btn = [[QYCLA_SPButton alloc] init];
        btn.imagePosition = SPButtonImagePositionTop;
        btn.imageTitleSpace = kScaleWidth(17);
        [btn setImage:[[UIImage imageNamed:obj[@"img"]]imageByResizeToSize:CGSizeMake(kScaleWidth(66), kScaleWidth(66))] forState:(UIControlStateNormal)];

        NSString *qyParm_str = obj[kHMD("selectImg")];

        if (qyParm_str.isNotBlank) {
                
            [btn setImage:[[UIImage imageNamed:obj[kHMD("selectImg")]] imageByResizeToSize:CGSizeMake(kScaleWidth(66), kScaleWidth(66))] forState:(UIControlStateSelected)];

            [btn setTitle:obj[@"seleted"] forState:(UIControlStateSelected)];

        }
        [btn setTitle:obj[@"desc"] forState:(UIControlStateNormal)];

        [btn setTitleColor:[[UIColor whiteColor] colorWithAlphaComponent:0.6] forState:(UIControlStateNormal)];
        btn.titleLabel.font = kGlobelMediumFont(15);
        
        btn.tag = idx;
        [btn addTarget:self action:@selector(touchBtn:) forControlEvents:UIControlEventTouchUpInside];
        
        [botmmView addSubview:btn];

        btn.whc_Size(kScaleWidth(66), kScaleWidth(105)).whc_CenterY(0);
        
        if (idx == 0) {
            btn.whc_CenterX(-kScaleWidth(110));
        } else if (idx == 1) {
            btn.whc_CenterX(0);
        } else {
            btn.whc_CenterX(kScaleWidth(110));
        }
    }];

}


- (UIView *)topNoticeView{
    if (!_topNoticeView) {
        UIView *topView = [UIView new];
        topView.backgroundColor = kRGBColor(0x000000, 0.2);
        topView.hidden = true;
        topView.layer.cornerRadius = kScaleWidth(6);
        UILabel *lab = [UILabel newLabByColor:kRGBColor(0xffffff, 0.6) font:kGlobelRegularFont(12)];
        [topView addSubview:lab];
        lab.numberOfLines = 0;
        lab.textAlignment = NSTextAlignmentCenter;
        lab.whc_CenterX(0).whc_TopSpace(kScaleWidth(12));
        lab.text = @"为了维护良好的绿色交友平台，严禁挑逗，性暗示。";
        
        
        _topNoticeView = topView;
    }
    return _topNoticeView;
}

- (void)setIsBoss:(BOOL)isBoss{
    _isBoss = isBoss;
    UILabel *lab = self.topNoticeView.subviews[0];
    lab.text = isBoss ?@"为了维护良好的绿色交友平台，严禁挑逗，性暗示。\n如对本次服务不满意，结束后请联系客服进行处理。":@"为了维护良好的绿色交友平台，严禁挑逗，性暗示。";

}


- (SVGAPlayer *)topSVG{
    if (!_topSVG) {
        SVGAPlayer *topSvg = [SVGAPlayer new];
        topSvg.loops = 1;
        topSvg.contentMode = UIViewContentModeScaleAspectFill;
        topSvg.delegate = self;
        _topSVG = topSvg;
    }
    return _topSVG;
}
- (SVGAPlayer *)botSVG{
    if (!_botSVG) {
        SVGAPlayer *topSvg = [SVGAPlayer new];
        topSvg.clearsAfterStop = false;
        topSvg.loops = 1;
        topSvg.contentMode = UIViewContentModeScaleAspectFill;
        _botSVG = topSvg;
    }
    return _botSVG;
}
- (SVGAPlayer *)centSVG{
    if (!_centSVG) {
        SVGAPlayer *topSvg = [SVGAPlayer new];
        topSvg.contentMode = UIViewContentModeScaleAspectFill;
        topSvg.delegate = self;
        

        _centSVG = topSvg;
    }
    return _centSVG;
}


- (UIView *)leftUView{
    if (!_leftUView) {
        UIView *view = [UIView new];
        
        QYCLA_UserModel *model = [QYCLA_UserDefaults qyFunc_getUserModel];
        
        UIImageView *bgim = [UIImageView qyFunc_markImageByName:[model.user_gender isEqualToString:kMale]?@"xddxh_sex1":@"xddxh_sex2"];
        [view addSubview:bgim];
        [bgim whc_AutoSize:0 top:0 right:0 bottom:0];
        
        QYCLA_BUserImageView *userimg = [QYCLA_BUserImageView new];
        userimg.contentMode = UIViewContentModeScaleAspectFill;
        [view addSubview:userimg];
        userimg.whc_SizeWH(kScaleWidth(100)).whc_Center(0, 0);
        [userimg qyFunc_setImageWithUrl:model.user_avatar];
        
        userimg.layer.cornerRadius = kScaleWidth(50);
        userimg.layer.masksToBounds = true;
        
        
        _leftUView = view;
    }
    return _leftUView;
}

- (UIView *)rightUView{
    if (!_rightUView) {
        UIView *view = [UIView new];
        
        QYCLA_UserModel *model = [QYCLA_UserDefaults qyFunc_getUserModel];
        
        UIImageView *bgim = [UIImageView qyFunc_markImageByName:![model.user_gender isEqualToString:kMale]?@"xddxh_sex1":@"xddxh_sex2"];
        [view addSubview:bgim];
        [bgim whc_AutoSize:0 top:0 right:0 bottom:0];
        bgim.tag = 2134;
        
        SVGAPlayer *topSvg = [SVGAPlayer new];
        topSvg.clearsAfterStop = false;
        topSvg.contentMode = UIViewContentModeScaleAspectFill;
        [bgim addSubview:topSvg];
        topSvg.whc_SizeWH(kScaleWidth(130)).whc_Center(0, 0);
        
//        MJWeakSelf
        [KKPSVG playByName2:@"callin_rig" completionBlock:^(SVGAVideoEntity * _Nullable videoItem) {
            topSvg.videoItem = videoItem;
            [topSvg startAnimation];
        }];

        
        QYCLA_BUserImageView *userimg = [QYCLA_BUserImageView new];
        userimg.contentMode = UIViewContentModeScaleAspectFill;

        [view addSubview:userimg];
        userimg.whc_SizeWH(0).whc_Center(0, 0);
        userimg.layer.cornerRadius = kScaleWidth(50);
        userimg.layer.masksToBounds = true;

        topSvg.tag = 5;
        userimg.tag = 6;

        _rightUView = view;
    }
    return _rightUView;
}

- (UILabel *)nameLab{
    if (!_nameLab) {
        UILabel *lab = [UILabel newLabByColor:kWhiteColor font:kGlobelMediumFont(20)];
        lab.text = @" ";
        [self addSubview:lab];
        lab.whc_CenterX(0).whc_TopSpaceToView(kScaleWidth(16), self.rightUView);
        
        
        QYCLA_UserModel *model = [QYCLA_UserDefaults qyFunc_getUserModel];
        lab.textColor = [model.user_gender isEqualToString:kFemale]?kColor(0xFF92A8):kColor(0x6CACFF);

        _nameLab = lab;
    }
    return _nameLab;
}

- (UILabel *)mintimeLab{
    if (!_mintimeLab) {
        UILabel *lab = [UILabel newLabByColor:[kWhiteColor colorWithAlphaComponent:0.7] font:kHelveticaFont(14)];
        [self addSubview:lab];
        lab.textAlignment = NSTextAlignmentCenter;
        lab.numberOfLines = 0;
        lab.whc_CenterX(0).whc_TopSpaceToView(kScaleWidth(20), self.nameLab).whc_Width(kScaleWidth(300)).whc_HeightAuto();
        _mintimeLab = lab;
    }
    return _mintimeLab;
}

- (UILabel *)topLab{
    if (!_topLab) {
        UILabel *lab = [UILabel newLabByColor:kWhiteColor font:kGlobelSemiboldFont(18)];
        lab.numberOfLines = 0;
        lab.textAlignment = NSTextAlignmentCenter;
        [self addSubview:lab];
        lab.whc_CenterX(0).whc_TopSpaceToView(12, self.centSVG);
        _topLab = lab;
    }
    return _topLab;
}


- (void)touchBkBtn:(UITapGestureRecognizer *)gesture {
    if (self.delegate && [self.delegate respondsToSelector:@selector(touchBkCustomBtn:)]) {
        [self.delegate touchBkCustomBtn:gesture.view.tag];
    }
//    NSLog(@"%ld",(long)gesture.view.tag);
}
    
- (void)touchBtn:(UIButton *)sender {
    if (self.delegate && [self.delegate respondsToSelector:@selector(touchVoiceBtn:)]) {
        [self.delegate touchVoiceBtn:sender];
    }
}

- (QYCLA_BkButtonView *)leftBtn{
    if (!_leftBtn) {
        QYCLA_BkButtonView *bt2122 = [[QYCLA_BkButtonView alloc]initByLk];
        bt2122.tag = 1;
        [bt2122 addGestureRecognizer:[[UITapGestureRecognizer alloc]initWithTarget:self action:@selector(touchBkBtn:)]];
        _leftBtn = bt2122;
    }
    return _leftBtn;
}
- (QYCLA_BkButtonView *)rightBtn{
    if (!_rightBtn) {
        QYCLA_BkButtonView *bt2122 = [[QYCLA_BkButtonView alloc]initByLm:self.isXdlm];
        bt2122.tag = 2;
        [bt2122 addGestureRecognizer:[[UITapGestureRecognizer alloc]initWithTarget:self action:@selector(touchBkBtn:)]];
        _rightBtn = bt2122;
    }
    return _rightBtn;
}
- (QYCLA_BkButtonView *)centBtn{
    if (!_centBtn) {
        QYCLA_BkButtonView *bt2122 = [[QYCLA_BkButtonView alloc]initByLm:self.isXdlm];
        bt2122.tag = 3;
        [bt2122 addGestureRecognizer:[[UITapGestureRecognizer alloc]initWithTarget:self action:@selector(touchBkBtn:)]];
        _centBtn = bt2122;
    }
    return _centBtn;
}


- (NSString *)returnNPrice {
    QYCLA_XdlmCardPirceModel *model = self.configModel.price[self.isXdlm?0:1];
    return [NSString stringWithFormat:@"（%@%@）",model.price,kCoinNameTechnician];
}


@end
