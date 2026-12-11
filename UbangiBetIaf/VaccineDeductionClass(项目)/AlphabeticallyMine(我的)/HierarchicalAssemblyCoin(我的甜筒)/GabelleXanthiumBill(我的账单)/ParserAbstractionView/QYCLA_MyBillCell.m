
#import "QYCLA_MyBillCell.h"
#import "QYCLA_MyBillModel.h"
#import "WHC_AutoLayout.h"


@interface QYCLA_MyBillCell ()

@property (nonatomic, weak) UIView *qyParm_bgView;
@property (nonatomic, weak) UILabel *qyParm_nameLabel;
@property (nonatomic, weak) UILabel *qyParm_timeLabel;
@property (nonatomic, weak) UILabel *detailLabel;

@property (nonatomic, weak) UIButton *showBtn;

@property (nonatomic, weak) UIView *qyParm_detailView;


@property (nonatomic, strong) QYCLA_MyBillModel *model;

@end

static NSString * const reuseId = @"QYCLA_MyBillCell";
@implementation QYCLA_MyBillCell

+ (instancetype)qyFunc_cellWithTableView:(UITableView *)tableView {
    
    QYCLA_MyBillCell *cell = [tableView dequeueReusableCellWithIdentifier:reuseId];
    
    if (!cell) {
        cell = [[QYCLA_MyBillCell alloc] initWithStyle:UITableViewCellStyleValue1 reuseIdentifier:reuseId];
    }
    return cell;
}

- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier {
    
    if (self = [super initWithStyle:style reuseIdentifier:reuseIdentifier]) {
        self.selectionStyle = UITableViewCellSelectionStyleNone;
        [self qyFunc_setUpCell];
        [self addLayout];
        self.backgroundColor = kBackgroundColor;
    }
    return self;
}

- (void)qyFunc_setUpCell {
    UIView *qyParm_bgView = [UIView new];
    [self.contentView addSubview:qyParm_bgView];
    [qyParm_bgView setBackgroundColor:[UIColor whiteColor]];
    self.qyParm_bgView = qyParm_bgView;
    
    UILabel *qyParm_nameLabel = [[UILabel alloc] init];
    qyParm_nameLabel.font = kGlobelRegularFont(14);
    qyParm_nameLabel.textColor = kColor(0x2b273a);
    [self.qyParm_bgView addSubview:qyParm_nameLabel];
    self.qyParm_nameLabel = qyParm_nameLabel;
    
    
    UILabel *qyParm_timeLabel = [[UILabel alloc] init];
    qyParm_timeLabel.font = kGlobelRegularFont(12);
    qyParm_timeLabel.textColor = kTitleColor999;
    [self.qyParm_bgView addSubview:qyParm_timeLabel];
    self.qyParm_timeLabel = qyParm_timeLabel;
    
    UILabel *detailLabel = [[UILabel alloc] init];
    detailLabel.textAlignment = NSTextAlignmentRight;
    detailLabel.font = kGlobelRegularFont(14);
    detailLabel.textColor = kColor(0x2b273a);
    [self.qyParm_bgView addSubview:detailLabel];
    self.detailLabel = detailLabel;
    
    UIButton *upBut = [UIButton new];
    [upBut setImage:[QYCLA_Image qyFunc_imageNamed:kHMD("my_bill_detail_down")] forState:UIControlStateNormal];

    [upBut setImage:[QYCLA_Image qyFunc_imageNamed:kHMD("my_bill_detail_up")] forState:UIControlStateSelected];

    upBut.userInteractionEnabled = false;
    [self.qyParm_bgView addSubview:upBut];
    self.showBtn = upBut;

}

- (void)addLayout {
    self.qyParm_bgView.whc_LeftSpace(kMargin15).whc_RightSpace(kMargin15).whc_TopSpace(12).whc_Height(kScaleWidth(60));
    
    CGFloat margin = kScaleWidth(12);
    self.qyParm_nameLabel.whc_LeftSpace(kMargin16).whc_Height(kMargin16).whc_TopSpace(margin);
    self.qyParm_timeLabel.whc_LeadingSpaceEqualView(self.qyParm_nameLabel).whc_Height(kScaleWidth(13)).whc_TopSpaceToView(kScaleWidth(7), self.qyParm_nameLabel);
    self.detailLabel.whc_Height(kScaleWidth(60)).whc_RightSpace(kScaleWidth(30));
    self.showBtn.whc_RightSpace(kScaleWidth(10)).whc_Size(kScaleWidth(12), kScaleWidth(7)).whc_CenterYToView(0, self.detailLabel);

    UILabel *lab = [UILabel new];
    [lab setBackgroundColor:kBackgroundColor];
    [self.qyParm_bgView addSubview:lab];
    lab.whc_TopSpace(kScaleWidth(60)).whc_LeftSpace(kMargin15).whc_RightSpace(kMargin15).whc_Height(1);
    
    UIView *stackView = [UIView new];
    [self.qyParm_bgView addSubview:stackView];
    stackView.whc_TopSpaceToView(0, lab).whc_LeftSpace(0).whc_RightSpace(0).whc_Height(0);
    self.qyParm_detailView = stackView;
}



- (void)qyFunc_setCellDataWithModel:(QYCLA_MyBillModel *)model :(BOOL)qyParm_isTechnician{
    self.model = model;
    self.qyParm_nameLabel.text = model.category_name;
    
    self.detailLabel.text = [NSString stringWithFormat:@"%@%@", model.coin, qyParm_isTechnician?kCoinNameTechnician:kCoinName];
    self.qyParm_timeLabel.text = [model.create_time qyFunc_returnDateFromTimeStamp];
    
    
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.01 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        [self.qyParm_bgView qyFunc_cornerAllCornersWithCornerRadius:kScaleWidth(6)];
    });
    
    self.showBtn.hidden = ![model.show_detail_flg isEqualToString:@"Y"];




    self.showBtn.selected = model.showBtnSelected;
    if (model.showBtnSelected && model.detailArray.count > 0) {
        CGFloat textHeight = kScaleWidth(25);
        CGFloat y = kScaleWidth(5);
        for (int i = 0; i<model.detailArray.count; i++) {
            YZEMyBillLogDetailModel *qyParm_detail = model.detailArray[i];
            UILabel *lab = [UILabel new];
            [lab setText:qyParm_detail.title];
            [lab setFont:kGlobelRegularFont(14)];
            [lab setTextColor:kTitleColor666];
            [self.qyParm_detailView addSubview:lab];
            lab.whc_TopSpace(y).whc_LeftSpace(kMargin16).whc_Height(textHeight);
            y += textHeight;
            
            if (qyParm_detail.target_type.isNotBlank) {
                UIButton *but = [UIButton new];
                [but setTitle:@"查看" forState:UIControlStateNormal];
                [but setTitleColor:kThemeColor2 forState:UIControlStateNormal];
                [but.titleLabel setFont:kGlobelRegularFont(14)];
                but.tag = i;
                [but addTarget:self action:@selector(clickShow:) forControlEvents:UIControlEventTouchUpInside];
                [self.qyParm_detailView addSubview:but];
                but.whc_CenterYToView(0, lab).whc_RightSpace(0).whc_HeightEqualView(lab).whc_Width(kScaleWidth(50));
                lab.whc_RightSpaceToView(0, but);
            }
        }
        y += kScaleWidth(5);
        self.qyParm_bgView.whc_Height(kScaleWidth(60) + y);
        self.qyParm_detailView.whc_Height(y);
    }else{
        self.qyParm_detailView.whc_Height(0);
        [self.qyParm_detailView removeAllSubviews];
        self.qyParm_bgView.whc_Height(kScaleWidth(60));
    }
}


- (void)clickShow:(UIButton *)sender {
    if (self.delegate && [self.delegate respondsToSelector:@selector(qyFunc_myBillCellDidPushWithType:withParmId:)]) {
        YZEMyBillLogDetailModel *qyParm_detail = self.model.detailArray[sender.tag];
        BillCellTargetType type;
        if ([qyParm_detail.target_type isEqualToString:kHMD("room")]) {


            type = BillCellTargetToRoom;
        }else if ([qyParm_detail.target_type isEqualToString:kHMD("profile")]){

            type = BillCellTargetToProfile;
        }else if ([qyParm_detail.target_type isEqualToString:kHMD("technician_order")]){

            type = BillCellTargetToTechnician_order;
        }else{
            return;
        }
        [self.delegate qyFunc_myBillCellDidPushWithType:type withParmId:qyParm_detail.target_param];
    }
}



@end
