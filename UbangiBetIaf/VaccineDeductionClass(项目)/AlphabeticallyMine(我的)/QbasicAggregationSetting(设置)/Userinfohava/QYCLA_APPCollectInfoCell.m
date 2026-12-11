//
//  QYCLA_APPCollectInfoCell.m
//  QYPUCT
//
//  Created by wqw on 2022/5/7.
//  Copyright © 2022 xuegao. All rights reserved.
//

#import "QYCLA_APPCollectInfoCell.h"
#import "WHC_AutoLayout.h"
#import "QYCLA_APPCollectInfoDetailVC.h"


@interface  QYCLA_APPCollectInfoCell ()

@property (nonatomic, weak) UILabel *titleLabel;
@property (nonatomic, weak) UIImageView *arrowImageView;


@property(nonatomic, weak) UIView *botCtView;

@property(nonatomic, assign) BOOL isZK;
@end

@implementation QYCLA_APPCollectInfoCell

- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier {
    if (self = [super initWithStyle:style reuseIdentifier:reuseIdentifier]) {
        self.selectionStyle = UITableViewCellSelectionStyleNone;
        [self setupView];
    }
    return self;
}

- (void)setupView {
    UILabel *titleLabel = [[UILabel alloc] init];
    titleLabel.textColor = kTitleColor222;
    titleLabel.font = kGlobelRegularFont(14);
    [self.contentView addSubview:titleLabel];
    self.titleLabel = titleLabel;

    UIImageView *arrowImageView = [[UIImageView alloc] init];
    arrowImageView.image = kIMAGEMake(kHMD("right_new"));
    [self.contentView addSubview:arrowImageView];
    self.arrowImageView = arrowImageView;

    titleLabel.whc_LeftSpace(kMargin16).whc_TopSpace(0).whc_Height(kScaleWidth(49));
    arrowImageView.whc_SizeWH(kScaleWidth(9)).whc_CenterYToView(0, titleLabel).whc_RightSpace(kMargin16);
    
    UIButton *centBtn = [UIButton new];
    [self.contentView addSubview:centBtn];
    centBtn.whc_LeftSpace(0).whc_RightSpace(0).whc_TopSpace(0).whc_Height(kScaleWidth(49));
    
    [centBtn addTarget:self action:@selector(touchZK) forControlEvents:UIControlEventTouchUpInside];

    UIView *btCtview = [UIView new];
    btCtview.layer.masksToBounds = true;
    [self.contentView addSubview:btCtview];
    btCtview.whc_LeftSpace(0).whc_RightSpace(0).whc_TopSpaceToView(0, titleLabel).whc_Height(0);
    self.botCtView = btCtview;
}


- (void)touchZK {
    if (self.clickZK) {
        self.clickZK();
    }
}






- (void)setFrame:(CGRect)frame{
    frame.origin.x = kScaleWidth(16);
    frame.size.width -= 2*kScaleWidth(16);

    [super setFrame:frame];
}


- (void)ksetDataModel:(QYCLA_APPCollectInfoDetailModel *)model{
    
    self.titleLabel.text = model.collect_info_title;
    
    [self.botCtView removeAllSubviews];
    
    UILabel *topLab = [UILabel newLabByColor:kTitleColor999 font:kGlobelRegularFont(12)];;
    topLab.text = kstrForMat(@"使用目的：", model.collect_info_purpose);
    [self.botCtView addSubview:topLab];
    
    CGFloat top = 0;
    CGFloat heigh = kScaleWidth(32);
    topLab.whc_LeftSpace(kMargin16).whc_TopSpace(top).whc_Height(heigh);
    top += heigh;

    for (int i =0; i<model.collect_info_scene.count ; i++) {
        QYCLA_APPCollectInfoDetail2Model *model2 = model.collect_info_scene[i];
        
        
        UILabel *topLab2 = [UILabel newLabByColor:kTitleColor999 font:kGlobelRegularFont(12)];;
        topLab2.text = kstrForMat(@"使用场景：", model2.collect_info_scene_remark);
        [self.botCtView addSubview:topLab2];
        topLab2.whc_LeftSpace(kMargin16).whc_TopSpace(top).whc_Height(heigh);
        top += heigh;
        
        UILabel *topLab22 = [UILabel newLabByColor:kTitleColor999 font:kGlobelRegularFont(12)];;
        topLab22.text = [NSString stringWithFormat:@"收集情况：%@次",@(model2.collect_info_times).stringValue];
        [self.botCtView addSubview:topLab22];
        topLab22.whc_LeftSpace(kMargin16).whc_TopSpace(top).whc_Height(heigh);
        top += heigh;

    }
    
    UILabel *toplabb = [UILabel new];
    [self.botCtView addSubview:toplabb];
    NSMutableAttributedString *att1 = [QYCLA_YZEGlobalTool qyFunc_markString:@"信息内容：" color:kTitleColor999 font:kGlobelRegularFont(12)];
    [att1 appendAttributedString:[QYCLA_YZEGlobalTool qyFunc_markString:@"点击查看" color:kColor(0x5090D4) font:kGlobelRegularFont(12)]];
    toplabb.attributedText = att1;
    toplabb.userInteractionEnabled = true;
    [toplabb addGestureRecognizer:[[UITapGestureRecognizer alloc]initWithTarget:self action:@selector(touchDetail)]];
    
    toplabb.whc_LeftSpace(kMargin16).whc_TopSpace(top).whc_Height(heigh);
    top += heigh;

    
    
    if (model.isZk == self.isZK) {
        return;;
    }
    self.isZK = model.isZk;
    if (self.isZK) {
        self.botCtView.whc_Height(top);
    }else{
        self.botCtView.whc_Height(0);
    }
//    self.botCtView.hidden = !self.isZK;
}

- (void)touchDetail {
    if (self.clickDetail) {
        self.clickDetail(self.index);
    }
}

@end
