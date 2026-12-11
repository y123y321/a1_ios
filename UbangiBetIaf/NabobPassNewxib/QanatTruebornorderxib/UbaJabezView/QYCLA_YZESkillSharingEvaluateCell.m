
#import "QYCLA_YZESkillSharingEvaluateCell.h"
#import "QYCLA_PublicLabel.h"
#import "WHC_AutoLayout.h"
#import "QYCLA_ExpandLabel.h"

@interface QYCLA_YZESkillSharingEvaluateCell()
@property (weak, nonatomic) IBOutlet UIImageView *qyParm_headImg;
@property (weak, nonatomic) IBOutlet QYCLA_PublicLabel *qyParm_nameLab;
@property (strong, nonatomic) IBOutletCollection(UIButton) NSArray *qyParm_startBtnArr;

@property (weak, nonatomic) IBOutlet QYCLA_PublicLabel *qyParm_timeLab;
@property (weak, nonatomic) IBOutlet QYCLA_PublicLabel *qyParm_contentLab;
@property (weak, nonatomic) IBOutlet UIView *qyParm_tagView;

@property (weak, nonatomic) IBOutlet UILabel *qyParm_lineLab;

@property (nonatomic, strong) QYCLA_ExpandLabel * qyParm_expandLabel;

@property(nonatomic, strong) UIButton *startImg;
@end

@implementation QYCLA_YZESkillSharingEvaluateCell

- (void)awakeFromNib {
    [super awakeFromNib];
    self.selectionStyle = UITableViewCellSelectionStyleNone;
    [self addLayout];
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.01 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        [self.qyParm_headImg qyFunc_cornerAllCornersWithCornerRadius:kScaleWidth(21)];
    });
    _qyParm_nameLab.font = kGlobelRegularFont(12);
    _qyParm_nameLab.textColor = kTitleColor222;
    _qyParm_timeLab.font = kGlobelRegularFont(10);
    _qyParm_timeLab.textColor = kTitleColor999;

}

- (void)setDataModel:(YZESkillSharingCategoryUserEvaluateModel *)model refreshCellBlock:(nonnull void (^)(void))block{
    for (UIButton *btn in _qyParm_startBtnArr) {
        btn.selected = false;
    }
    [_qyParm_headImg qyFunc_setImagePlaceWithUrl:model.user_avatar];

    [_qyParm_nameLab setText:model.user_nickname];
    [_qyParm_timeLab setText:[model.technician_evaluate_create_time qyFunc_returnThisYearDateFromTimeStamp]];

    kWeakObj(self);
    _qyParm_expandLabel.block = ^(CGFloat height) {
        kStrongObj(self);
        self.qyParm_expandLabel.whc_Height(height);
    };
    _qyParm_expandLabel.qyParm_clickBlock = ^{
        if (block) {
            block();
        }
    };
    _qyParm_expandLabel.qyParm_isExpand = model.expand;
    [_qyParm_expandLabel setExpandAtt:model.technician_evaluate_content.isNotBlank?model.technician_evaluate_content:@"这个人很懒，没有填写评价" YYLabelW:kWidth-kMargin15*4 MaxLineNum:2 font:kGlobelRegularFont(12) color:kTitleColor222 LineSpace:5];
    
    
    NSString *imgurl = kHMD("icon_satisfaction");

    NSString *imgustr = @"满意";
    if (model.technician_evaluate_score.integerValue<3) {
        imgurl = kHMD("icon_discontent");

        imgustr = @"不满意";
    }else if (model.technician_evaluate_score.integerValue<5){
        imgurl = kHMD("icon_general");

        imgustr = @"一般";
    }
    UIImage *img = [kIMAGEMake(imgurl) imageByResizeToSize:CGSizeMake(kScaleWidth(24), kScaleWidth(24))];
    [self.startImg setImage:img forState:UIControlStateNormal];
    [self.startImg setTitle:imgustr forState:UIControlStateNormal];
    
    
    [_qyParm_tagView.subviews makeObjectsPerformSelector:@selector(removeFromSuperview)];
    if (model.technician_evaluate_title && model.technician_evaluate_title.isNotBlank) {
        NSArray *qyParm_titleArr = [model.technician_evaluate_title componentsSeparatedByString:@","];




        CGFloat height = [self setupData:qyParm_titleArr];
        _qyParm_tagView.whc_Height(height);
        _qyParm_lineLab.whc_TopSpaceToView(kMargin15+kMargin20 + height, _qyParm_expandLabel);

    }else{
        _qyParm_tagView.whc_Height(0);
        _qyParm_lineLab.whc_TopSpaceToView(kMargin15, _qyParm_expandLabel);
    }
}


- (void)setSelected:(BOOL)selected animated:(BOOL)animated {
    [super setSelected:selected animated:animated];

}

- (void)addLayout {
    _qyParm_headImg.whc_TopSpace(kMargin15).whc_LeftSpace(kMargin15).whc_Size(kScaleWidth(32), kScaleWidth(32));

    _qyParm_nameLab.whc_TopSpace(kMargin15).whc_LeftSpaceToView(kScaleWidth(8), _qyParm_headImg).whc_WidthAuto();
    CGFloat x = kScaleWidth(12.5);
    for (UIButton *btn in _qyParm_startBtnArr) {
        btn.hidden = true;

    }
    
    
    _qyParm_timeLab.whc_LeftSpaceEqualView(_qyParm_nameLab).whc_TopSpaceToView(2, _qyParm_nameLab);
    
    UIButton *but = [UIButton new];
    [but setTitleColor:kTitleColor999 forState:UIControlStateNormal];
    [but.titleLabel setFont:kGlobelRegularFont(10)];
    self.startImg = but;
    [self.contentView addSubview:but];
    but.whc_RightSpace(kMargin15).whc_CenterYToView(0, _qyParm_headImg);
    
    
    [self addSubview:self.qyParm_expandLabel];
    self.qyParm_expandLabel.whc_TopSpaceToView(kMargin16, _qyParm_headImg).whc_LeftSpace(kMargin15).whc_RightSpace(kMargin15).whc_HeightAuto();
    _qyParm_contentLab.hidden = true;
    
    _qyParm_tagView.whc_TopSpaceToView(kMargin15, self.qyParm_expandLabel).whc_LeftSpace(0).whc_RightSpace(0).whc_Height(10);
    _qyParm_lineLab.backgroundColor = kLineColor;
    _qyParm_lineLab.whc_TopSpaceToView(kMargin15, _qyParm_expandLabel).whc_LeftSpace(kMargin16).whc_RightSpace(kMargin16).whc_Height(1);
}

- (QYCLA_ExpandLabel *)qyParm_expandLabel{
    if (!_qyParm_expandLabel) {
        _qyParm_expandLabel = [[QYCLA_ExpandLabel alloc]init];
    }
    return _qyParm_expandLabel;
}

- (CGFloat)setupData:(NSArray *)qyParm_titleArr{
    
    CGFloat currentX = kMargin15;
    CGFloat currentY = 0;
    CGFloat spaceX = kScaleWidth(8);     
    CGFloat spaceY = kScaleWidth(8);     
    CGFloat marginRL = kScaleWidth(9);   
    CGFloat lineH = kScaleWidth(19);
    
    
    for (int i = 0; i< qyParm_titleArr.count; i++) {
        NSString *keyword = qyParm_titleArr[i];
        if (keyword == nil) continue;
        if (![keyword isKindOfClass:NSString.class]) keyword = [keyword description];
        CGFloat width = [keyword sizeWithAttributes:@{NSFontAttributeName:kGlobelRegularFont(10)}].width + marginRL;
        UIButton *button = [self getBtn:i :keyword];
        [_qyParm_tagView addSubview:button];
        if (width > kWidth - kMargin15*2) {
            currentY += currentX == kMargin15 ? 0:(lineH+spaceY); 
            currentX = kMargin15;
            button.whc_LeftSpace(currentX).whc_TopSpace(currentY).whc_Width(kWidth-kMargin15*2).whc_Height(lineH);
            currentX = kMargin15; 
            currentY += lineH+spaceY;
        }
        else if (kWidth-currentX-kMargin15-3 > width) {
            button.whc_LeftSpace(currentX).whc_TopSpace(currentY).whc_Width(width).whc_Height(lineH);
            currentX += width+spaceX;
        }
        else{
            currentY += lineH+spaceY;
            currentX = kMargin15;
            button.whc_LeftSpace(currentX).whc_TopSpace(currentY).whc_Width(width).whc_Height(lineH);
            currentX += width+spaceX;
        }
    }
    return currentY+lineH ;
}

- (UIButton *)getBtn:(int)index :(NSString *)title {
    UIButton *button = [[UIButton alloc]init];
    button.tag = index;
    button.backgroundColor = kLineColor;
    button.titleLabel.lineBreakMode = NSLineBreakByTruncatingTail;
    button.titleLabel.font = kGlobelRegularFont(10);
    button.layer.cornerRadius = 3;
    [button setTitle:title forState:UIControlStateNormal];
    [button setTitleColor:kTitleColor666 forState:UIControlStateNormal];
    return button;
}




- (void)handleBtn:(UIButton *)btn{
    
}

@end
