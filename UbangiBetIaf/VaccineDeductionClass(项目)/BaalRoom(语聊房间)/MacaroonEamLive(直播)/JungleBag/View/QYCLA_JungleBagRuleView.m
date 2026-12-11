//
//  QYCLA_JungleBagRuleView.m
//  QYPUCT
//
//  Created by wqw on 2022/4/22.
//  Copyright © 2022 xuegao. All rights reserved.
//

#import "QYCLA_JungleBagRuleView.h"
#import "QYCLA_LiveJungleBagVM.h"
#import "LEEAlert.h"

#import "WHC_AutoLayout.h"


@interface QYCLA_JungleBagRuleView()
@property(nonatomic, strong) QYCLA_JungleBagConfigModel *configModel;

@property(nonatomic, strong) UIScrollView *scrView;

@property(nonatomic, strong) UILabel *bottmLab;

@property(nonatomic, strong) UIView *topView;
@property(nonatomic, strong) UIView *topView2;

@end



@implementation QYCLA_JungleBagRuleView

- (instancetype)init
{
    self = [super init];
    if (self) {
        self.size = CGSizeMake(kScaleWidth(335), kScaleWidth(405));
        
        [self setupView];
        [self getData];
    }
    return self;
}

- (void)getData {
    MJWeakSelf
    [QYCLA_LiveJungleBagVM qyFunc_luckyBagConfigWithParameters:@{@"get_conf":@"Y"} qySucHandler:^(id  _Nonnull responseObject) {
        QYCLA_JungleBagConfigModel *model = [QYCLA_JungleBagConfigModel yy_modelWithDictionary:responseObject];
        weakSelf.configModel = model;
        [weakSelf reloadView];
    }];
}


- (void)reloadView {

    CGFloat top = 0;
    CGFloat heigt = kScaleWidth(30);
    CGFloat widht = kScaleWidth(94);

    
    for (int i = 0; i<self.configModel.pool_conf.count+1; i++) {
        NSArray *arr = @[];
        if (i==0) {
            arr = @[@"礼物名称",@"价值(金币)",@"概率"];
        }else{
            QYCLA_JungleGiftDetailModel *model = self.configModel.pool_conf[i-1];
            arr = @[model.gift_name,model.gift_coin,kstrForMat(model.rate, @"\%")];
        }
        if (i==1) {
            heigt = kScaleWidth(80);
        }
        CGFloat left = 0;
        for (int index = 0; index < arr.count; index++) {
            UILabel *lab1 = [UILabel new];
            if (i==0) {
                lab1.textColor = kColor(0xDEFCF1);
                lab1.font = kGlobelMediumFont(13);
                lab1.backgroundColor = kColor(0x11865C);
            }else{
                lab1.textColor = kRGBColor(0x83D8B9, 0.85);
                lab1.font = kGlobelRegularFont(12);
            }
            lab1.numberOfLines = 0;
            lab1.textAlignment = NSTextAlignmentCenter;
            lab1.layer.borderWidth = 0.5;
            lab1.layer.borderColor = kColor(0x67A790).CGColor;
            [self.topView addSubview:lab1];
            
            lab1.whc_Size(widht, heigt).whc_TopSpace(top).whc_LeftSpace(left);
            left += widht;
            
            if (index == 0 && i!= 0) {
                QYCLA_JungleGiftDetailModel *model = self.configModel.pool_conf[i-1];
                UIImageView *newimg = [UIImageView new];
                UILabel *newlab = [UILabel newLabByColor:kRGBColor(0x83D8B9, 0.85) font:kGlobelRegularFont(12)];
                [lab1 addSubview:newimg];
                [lab1 addSubview:newlab];
                newimg.whc_SizeWH(kScaleWidth(56)).whc_CenterX(0).whc_TopSpace(kScaleWidth(4));
                newlab.whc_CenterX(0).whc_TopSpaceToView(kScaleWidth(2), newimg);
                [newimg qyFunc_setImageWithUrl:model.gift_logo];
                newlab.text = arr[index];
            }else{
                lab1.text = arr[index];
            }
        }
        top += heigt;
    }
    self.topView.whc_Height(top);
    
    heigt = kScaleWidth(30);
    top = 0;
    for (int i = 0; i<self.configModel.exchange_conf.count+1; i++) {
        NSArray *arr = @[];
        if (i==0) {
            arr = @[@"礼物名称",@"价值(金币)",@"丛林之星数量"];
        }else{
            QYCLA_JungleGiftDetailModel *model = self.configModel.exchange_conf[i-1];
            arr = @[model.gift_name,model.gift_coin,kstrForMat(@(model.star_num).stringValue, @"颗")];
        }
        if (i==1) {
            heigt = kScaleWidth(80);
        }

        CGFloat left = 0;
        for (int index = 0; index < arr.count; index++) {
            UILabel *lab1 = [UILabel new];
            if (i==0) {
                lab1.textColor = kColor(0xDEFCF1);
                lab1.font = kGlobelMediumFont(13); //(index ==arr.count-1?kGlobelMediumFont(10): kGlobelMediumFont(13));
                lab1.backgroundColor = kColor(0x11865C);
            }else{
                lab1.textColor = kRGBColor(0x83D8B9, 0.85);
                lab1.font = kGlobelRegularFont(12);
            }
            lab1.numberOfLines = 0;
            lab1.textAlignment = NSTextAlignmentCenter;
            lab1.layer.borderWidth = 0.5;
            lab1.layer.borderColor = kColor(0x67A790).CGColor;
            [self.topView2 addSubview:lab1];
            
            lab1.whc_Size(widht, heigt).whc_TopSpace(top).whc_LeftSpace(left);
            left += widht;
            

            if (index == 0 && i!= 0) {
                QYCLA_JungleGiftDetailModel *model = self.configModel.exchange_conf[i-1];
                UIImageView *newimg = [UIImageView new];
                UILabel *newlab = [UILabel newLabByColor:kRGBColor(0x83D8B9, 0.85) font:kGlobelRegularFont(12)];
                [lab1 addSubview:newimg];
                [lab1 addSubview:newlab];
                newimg.whc_SizeWH(kScaleWidth(56)).whc_CenterX(0).whc_TopSpace(kScaleWidth(4));
                newlab.whc_CenterX(0).whc_TopSpaceToView(kScaleWidth(2), newimg);
                [newimg qyFunc_setImageWithUrl:model.gift_logo];
                newlab.text = arr[index];
            }else{
                lab1.text = arr[index];
            }
        }
        top += heigt;
    }
    self.topView2.whc_Height(top);

    
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.1 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        self.scrView.contentSize = CGSizeMake(self.width, self.bottmLab.whc_maxY + 20);
    });
}

- (void)setupView {
    UIImageView *bgimg = [[UIImageView alloc]initWithImage:[UIImage imageWithGradualChangingColor:^(QQGradualChangingColor *graColor) {
        graColor.type = QQGradualChangeTypeUpToDown;
        graColor.fromColor = kColor(0x0B714C);
        graColor.toColor = kColor(0x0B714C);
    } size:self.size cornerRadius:QQRadiusMake(12, 12, 0, 0)]];
    bgimg.layer.cornerRadius = 12;
    bgimg.layer.borderColor = kColor(0xFFE81D).CGColor;
    bgimg.layer.borderWidth = 1;
    [self addSubview:bgimg];
    [bgimg whc_AutoSize:0 top:0 right:0 bottom:-12];

    
    
//    UILabel *lab1 = [UILabel newLabByColor:kWhiteColor font:kGlobelSemiboldFont(16)];
//    lab1.text = @"玩法介绍";
//    [self addSubview:lab1];
//    lab1.whc_CenterX(0).whc_TopSpace(kScaleWidth(12));
//
//
//    UIView *line = [UIView new];
//    [self addSubview:line];
//    line.backgroundColor = kWhiteColor;
//    line.alpha = 0.1;
//    line.whc_Size(kScaleWidth(345), 0.5).whc_CenterX(0).whc_TopSpace(kScaleWidth(46));
    
    
    UIScrollView *scriview = [UIScrollView new];
    scriview.showsVerticalScrollIndicator = false;
    [self addSubview:scriview];
    scriview.whc_LeftSpace(0).whc_RightSpace(0).whc_BottomSpace(0).whc_TopSpace(0);
    self.scrView = scriview;
    
    [self setupCentView];
    
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.1 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        self.scrView.contentSize = CGSizeMake(self.width, self.bottmLab.whc_maxY + 20);
    });


    UIButton *but = [UIButton new];
    [but setImage:[kIMAGEMake(@"navigationbar_close") kkkimageWithTintColor:kColor(0xDEFCF1)] forState:UIControlStateNormal];
    [self addSubview:but];
    but.whc_SizeWH(kScaleWidth(18)).whc_RightSpace(8).whc_TopSpace(8);
    [but addBlockForControlEvents:UIControlEventTouchUpInside block:^(id  _Nonnull sender) {
        [QYCLA_YZEGlobalTool qyFunc_closeLee];
    }];
}

- (void)setupCentView {
    UIImage *img1 = [kIMAGEMake(@"icon_pull_right") kkkimageWithTintColor:kColor(0xDEFCF1)];
    
    UIImageView *corim = [[UIImageView alloc]initWithImage:img1];
    
    UILabel *lab1 = [UILabel newLabByColor:kColor(0xDEFCF1) font:kGlobelMediumFont(13)];
    lab1.text = @"礼物概率";

    UILabel *lab2 = [UILabel newLabByColor:kColor(0x83D8B9) font:kGlobelRegularFont(12)];
    lab2.numberOfLines = 0;
    
    lab2.attributedText = [self backAttr: @"1、丛林福袋仅可以为主播开启，开启后将为主播随机送出一款礼物。\n2、开启后主播将收到开出礼物实际价值的魅力值及雪糕，自己将获得福袋对应的财富值。"];

    
    UIView *topcentView = [UIView new];
    

    UIImageView *corim2 = [[UIImageView alloc]initWithImage:img1];
    UILabel *lab11 = [UILabel newLabByColor:kColor(0xDEFCF1) font:kGlobelMediumFont(13)];
    lab11.text = @"寻宝之旅，隐藏奖励";

    UILabel *lab22 = [UILabel newLabByColor:kColor(0x83D8B9) font:kGlobelRegularFont(12)];
    lab22.numberOfLines = 0;
    lab22.attributedText = [self backAttr: @"1、主播集齐一定数量的丛林之星可额外获取相应价值的礼物。\n2、礼物将累计获取，每集齐36颗自动清零重新开始。"];

    UIView *topcentView2 = [UIView new];
    self.topView2 = topcentView2;
    self.topView = topcentView;
    
    kCornerViewBorderRadius(topcentView, 15, 1, kColor(0x65A58E));
    kCornerViewBorderRadius(topcentView2, 15, 1, kColor(0x65A58E));

    
    UIImageView *corim3 = [[UIImageView alloc]initWithImage:img1];
    UILabel *lab33 = [UILabel newLabByColor:kColor(0xDEFCF1) font:kGlobelMediumFont(13)];
    lab33.text = @"玩法说明";

    UILabel *lab44 = [UILabel newLabByColor:kColor(0x83D8B9) font:kGlobelRegularFont(12)];
    
    lab44.numberOfLines = 0;
    lab44.attributedText = [self backAttr: @"1、在使用金币购买福袋后，用户所获得的虚拟礼物即由系统确定完成，平台不提供任何更改、退回、撤销等服务。用户不得要求平台或主播退还所消费的金币及虚拟礼物。\n2、开福袋所消耗的金币，将100%用于福袋礼物。\n3、福袋功能属于概率游戏，风险及后果需个人承担，建议用户合理参与，请勿沉迷。\n4、平台对未成年人未经许可擅自使用福袋服务过程中及所产生的一切后果不承担任何责任。\n5、如果用户不同意平台对本说明的相关条款所做的修改，用户有权停止使用福袋功能，如继续使用此功能，则视为用户接受本说明所做的修改。\n6、对免责声明的解释，修改及更新权均属于平台所有。"];

    
    [self.scrView addSubview:corim];
    [self.scrView addSubview:lab1];
    [self.scrView addSubview:lab2];
    [self.scrView addSubview:topcentView];

    [self.scrView addSubview:corim2];
    [self.scrView addSubview:lab11];
    [self.scrView addSubview:lab22];
    [self.scrView addSubview:topcentView2];

    
    [self.scrView addSubview:corim3];
    [self.scrView addSubview:lab33];
    [self.scrView addSubview:lab44];

    CGFloat space = 10;

    corim.whc_SizeWH(kScaleWidth(8)).whc_TopSpace(kScaleWidth(22)).whc_LeftSpace(kMargin15);
    lab1.whc_CenterYToView(0, corim).whc_LeftSpaceToView(8, corim);
    lab2.whc_TopSpaceToView(space, lab1).whc_LeftSpaceEqualView(lab1).whc_Width(kScaleWidth(282)).whc_HeightAuto();
    
    topcentView.whc_Height(0).whc_LeftSpace(kScaleWidth(30)).whc_WidthEqualView(lab2).whc_TopSpaceToView(space, lab2);
    
    
    corim2.whc_SizeEqualView(corim).whc_LeftSpaceEqualView(corim).whc_TopSpaceToView(kScaleWidth(26), topcentView);
    lab11.whc_CenterYToView(0, corim2).whc_LeftSpaceEqualView(lab1);
    lab22.whc_LeftSpaceEqualView(lab1).whc_TopSpaceToView(space, lab11).whc_WidthEqualView(lab2).whc_HeightAuto();
    
    topcentView2.whc_Height(0).whc_LeftSpace(kScaleWidth(30)).whc_WidthEqualView(lab2).whc_TopSpaceToView(space, lab22);
    
    corim3.whc_SizeEqualView(corim).whc_LeftSpaceEqualView(corim).whc_TopSpaceToView(kScaleWidth(26), topcentView2);
    lab33.whc_CenterYToView(0, corim3).whc_LeftSpaceEqualView(lab1);
    lab44.whc_LeftSpaceEqualView(lab1).whc_TopSpaceToView(space, lab33).whc_WidthEqualView(lab2).whc_HeightAuto();


    self.bottmLab = lab44;
}


- (NSAttributedString *)backAttr:(NSString *)str {
    NSMutableAttributedString *atr1 = [QYCLA_YZEGlobalTool qyFunc_markString:str color:kColor(0x83D8B9) font:kGlobelRegularFont(12)];
    atr1.yy_paragraphSpacing = 7;
    return atr1;
}


@end
