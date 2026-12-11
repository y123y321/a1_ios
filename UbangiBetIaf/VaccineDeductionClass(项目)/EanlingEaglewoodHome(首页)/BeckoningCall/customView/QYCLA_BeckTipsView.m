//
//  QYCLA_BeckTipsView.m
//  QYPUCT
//
//  Created by wqw on 2022/3/24.
//  Copyright © 2022 xuegao. All rights reserved.
//

#import "QYCLA_BeckTipsView.h"
#import "LEEAlert.h"
#import "WHC_AutoLayout.h"


@interface QYCLA_BeckTipsView()

@property(nonatomic, strong) UILabel *topLab;
@property(nonatomic, strong) UILabel *contentLab;
@property(nonatomic, strong) UILabel *btmContentLab;

@property(nonatomic, strong) UIImageView *btmImg;

@property (copy,nonatomic)void(^clickBlock)(void);

@end


@implementation QYCLA_BeckTipsView


- (instancetype)init
{
    self = [super init];
    if (self) {
        [self setupView];
    }
    return self;
}

- (instancetype)initBottom{
    self = [super init];
    if (self) {
        self.size = CGSizeMake(kScaleWidth(343), kScaleWidth(220));
        [self setupView2];
    }
    return self;
}


- (void)setupView {
    
    UIImageView *topBg = [UIImageView qyFunc_markImageByName:@"xddxh_wxts"];
    [self addSubview:topBg];
    
}


- (void)setupView2 {
    UIView *bgView = [UIView new];
    [self addSubview:bgView];
    [bgView whc_AutoSize:0 top:kScaleWidth(10) right:0 bottom:0];
    bgView.layer.cornerRadius = kScaleWidth(12);
    
    bgView.backgroundColor = [UIColor clearColor];
    
    UIImageView *topBg = [[UIImageView alloc] initWithImage:kIMAGEMake(@"xddxh_tctb") ];
    [self addSubview:topBg];
    

    UILabel *lab1 = [UILabel newLabByColor:kTitleColor222 font:kGlobelSemiboldFont(18)];
    [self addSubview:lab1];
    self.topLab = lab1;
    
    UILabel *lab2 = [UILabel new];
    lab2.numberOfLines = 0;
    lab2.textAlignment = NSTextAlignmentCenter;
    [self addSubview:lab2];
    self.contentLab = lab2;
    

    [topBg whc_AutoSize:0 top:0 right:0 bottom:0];
//    topBg.whc_TopSpace(0).whc_CenterX(0).whc_Width(kScaleWidth(343)).whc_Height(kScaleWidth(72));
//    lab1.whc_CenterX(0).whc_TopSpace(kScaleWidth(70));
    lab2.whc_LeftSpace(kScaleWidth(16)).whc_RightSpace(kScaleWidth(16)).whc_TopSpace(kScaleWidth(70)).whc_BottomSpace(kScaleWidth(100));
    
    
    UIImageView *bgotBgimage = [[UIImageView alloc]initWithImage:[UIImage imageWithGradualChangingColor:^(QQGradualChangingColor *graColor) {
        graColor.type = QQGradualChangeTypeLeftToRight;
        graColor.fromColor = kColor(0xF26AFF);
        graColor.toColor = kColor(0x766BFF);
    } size:CGSizeMake(kScaleWidth(210), kScaleWidth(50)) cornerRadius:QQRadiusMakeSame(kScaleWidth(25))]];
    [self addSubview:bgotBgimage];

    UIImageView *botImg = [UIImageView qyFunc_markImageByName:@"xddxh_wzdl_tp"];
    [bgotBgimage addSubview:botImg];
    self.btmImg = botImg;
    
    UILabel *botLa = [UILabel newLabByColor:kWhiteColor font:kGlobelRegularFont(12)];
    [bgotBgimage addSubview:botLa];
    self.btmContentLab = botLa;
    
    UIButton *bottm = [UIButton new];
    [self addSubview:bottm];
    [bottm addTarget:self action:@selector(touchBtm) forControlEvents:UIControlEventTouchUpInside];
    
    UIButton *rightBtn = [UIButton new];
    [rightBtn setBackgroundImage:kIMAGEMake(@"white_close") forState:UIControlStateNormal];
    rightBtn.hidden = true;
    rightBtn.tag = 87523432;
    [self addSubview:rightBtn];
    rightBtn.whc_SizeWH(kScaleWidth(15)).whc_RightSpace(13).whc_TopSpace(13);
    [rightBtn addBlockForControlEvents:UIControlEventTouchUpInside block:^(id  _Nonnull sender) {
        [LEEAlert closeWithCompletionBlock:nil];
    }];
    
    bgotBgimage.whc_Size(kScaleWidth(210), kScaleWidth(50)).whc_CenterX(0).whc_BottomSpace(kScaleWidth(14));
    botLa.whc_CenterX(0).whc_BottomSpace(kScaleWidth(5));
    bottm.whc_SizeEqualView(bgotBgimage).whc_CenterToView(CGPointZero, bgotBgimage);
    
    
    botImg.whc_CenterX(0).whc_Size(kScaleWidth(70), kScaleWidth(20)).whc_CenterY(0);
}


- (void)kSetTitle :(NSString *)title withContent:(NSString *)cont content2:(NSString *)cont2 withBotString:(NSString *)botStr imageName:(NSString *)img click:(void(^)(void))block{

//    self.topLab.text = title;
    self.btmContentLab.text = botStr;
    if (botStr.isNotBlank) {
        self.btmContentLab.superview.subviews[0].whc_CenterY(-kScaleWidth(10));
    }

    NSMutableAttributedString *att1 = [QYCLA_YZEGlobalTool qyFunc_markString:cont color:kColor(0xEFFFFE) font:kGlobelRegularFont(14)];
    if (cont2.isNotBlank) {
        [att1 setAttributes:@{NSFontAttributeName:kGlobelRegularFont(14),NSForegroundColorAttributeName:kColor(0x7BD8FA)} range:[cont rangeOfString:cont2]];
    }
    self.contentLab.attributedText = att1;

    if (img.isNotBlank) {
        self.btmImg.image = kIMAGEMake(img);
    }
    
    self.clickBlock = block;
}


- (void)touchBtm {
    [LEEAlert closeWithCompletionBlock:self.clickBlock];
}


+ (void)showSheet:(UIView *)view clickClose:(BOOL)isClose {
    if (!isClose) {
        [view viewWithTag:87523432].hidden = false;
    }
    
    LEEAlert.actionsheet.config
    .LeeHeaderColor([UIColor clearColor])
    .LeeCustomView(view)
    .LeeHeaderInsets(UIEdgeInsetsMake(0, 0, 0, 0))
    .LeeHeaderColor([UIColor clearColor])
    .LeeActionSheetBottomMargin(kScaleWidth(16))
    .LeeBackgroundStyleTranslucent(0.2)
//    .LeeActionSheetBackgroundColor([UIColor whiteColor])
//    .LeeCornerRadii(CornerRadiiMake(18, 18, 0, 0))
    
//    .LeeAvoidKeyboard(false)
    
//    .LeeIsScrollEnabled(view.size.height > kHeight - kNavigationBarHeight)
    .LeeMaxWidth(view.width)
    .LeeQueue(true)
    .LeePriority(100)
    .LeeClickBackgroundClose(isClose)
    .LeeIdentifier(@"beckTips")
    .LeeShow();
}

+ (void)showSheet:(UIView *)view {
    [QYCLA_BeckTipsView showSheet:view clickClose:true];
}




+ (void)showViewByTitle:(NSString *)title content:(NSString *)content leftTitle:(NSString *)leftTitl leftAction:(void (^)(void))leftAction rightRititle:(NSString *)rightRititle rightAction:(void (^)(void))rightAction {
    
    UIView *topView = [UIView new];
    topView.size = CGSizeMake(kScaleWidth(295), kScaleWidth(220));
    
    
    UIView *vgView = [UIView new];;
    vgView.backgroundColor = [UIColor clearColor];
    vgView.layer.cornerRadius = kScaleWidth(12);
    [topView addSubview:vgView];
    [vgView whc_AutoSize:0 top:0 right:0 bottom:0];
    
    
//    topView.backgroundColor = kRedColor;
    
    UIImageView *topBg = [UIImageView qyFunc_markImageByName:@"xddxh_wxts"];
    [topView addSubview:topBg];
//    topBg.whc_CenterX(0).whc_TopSpace(0).whc_Size(kScaleWidth(295), kScaleWidth(59));
    [topBg whc_AutoSize:0 top:0 right:0 bottom:0];
    
//    UILabel *toplab = [UILabel newLabByColor:kTitleColor222 font:kGlobelSemiboldFont(18)];
//    toplab.text = title;
//    [topView addSubview:toplab];
//    toplab.whc_CenterX(0).whc_TopSpace(kScaleWidth(85));
    
    UILabel *topla2 = [UILabel newLabByColor:kColor(0xEFFFFE) font:kGlobelRegularFont(14)];
    topla2.text = content;
    topla2.numberOfLines = 0;
    topla2.textAlignment = NSTextAlignmentCenter;
    [topView addSubview:topla2];

    
    UIButton *leftBnt = [UIButton newBtnByPram:kColor(0x7161C7) font:kGlobelMediumFont(14) title:leftTitl];
    leftBnt.backgroundColor = kColor(0x322D74);
    UIButton *leftBnt2 = [UIButton newBtnByPram:kWhiteColor font:kGlobelMediumFont(14) title:rightRititle];
    [leftBnt2 setBackgroundImage:[UIImage imageWithGradualChangingColor:^(QQGradualChangingColor *graColor) {
        graColor.fromColor = kColor(0xF26AFF);
        graColor.toColor = kColor(0x766BFF);
        graColor.type = QQGradualChangeTypeLeftToRight;
    } size:CGSizeMake(kScaleWidth(124), kScaleWidth(40)) cornerRadius:QQRadiusMakeSame( kScaleWidth(20))] forState:UIControlStateNormal];

    [topView addSubview:leftBnt];
    [topView addSubview:leftBnt2];

    kCornerViewBorderRadius(leftBnt, kScaleWidth(20), 1, kColor(0x7161C7));

    leftBnt.whc_Size(kScaleWidth(124), kScaleWidth(40)).whc_BottomSpace(kScaleWidth(20)).whc_LeftSpace(kScaleWidth(20));
    leftBnt2.whc_SizeEqualView(leftBnt).whc_RightSpace(kScaleWidth(20)).whc_CenterYToView(0, leftBnt);

    
    [leftBnt addBlockForControlEvents:UIControlEventTouchUpInside block:^(id  _Nonnull sender) {
        [LEEAlert closeWithCompletionBlock:leftAction];
    }];
    [leftBnt2 addBlockForControlEvents:UIControlEventTouchUpInside block:^(id  _Nonnull sender) {
        [LEEAlert closeWithCompletionBlock:rightAction];
    }];
    

    topla2.whc_TopSpace(kScaleWidth(70)).whc_BottomSpaceToView(-30, leftBnt).whc_LeftSpace(40).whc_RightSpace(40);


    [LEEAlert alert].config
    .LeeBackGroundColor([UIColor clearColor])
    .LeeHeaderColor([UIColor clearColor])
    .LeeMaxWidth(topView.width)
    .LeeAddCustomView(^(LEECustomView *custom) {
        custom.view = topView;
        custom.positionType = LEECustomViewPositionTypeCenter;
    })
    .LeeClickBackgroundClose(YES)
    .LeeCloseComplete(^{
//        [cardView qyFunc_dellocView];
    })
    .LeeQueue(true)
    .LeePriority(100)
    .LeeShow();



}

@end
