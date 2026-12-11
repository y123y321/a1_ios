
#import "QYCLA_MyEarningDetailCell.h"
#import "QYCLA_MyBillModel.h"
#import "WHC_AutoLayout.h"


@interface QYCLA_MyEarningDetailCell ()

@property (nonatomic, weak) UIImageView *qyParm_iconImage;
@property (nonatomic, weak) UILabel *qyParm_nameLabel;
@property (nonatomic, weak) UILabel *qyParm_timeLabel;
@property (nonatomic, weak) UILabel *detailLabel;

@property (nonatomic, weak) UIButton *showBtn;

@property (nonatomic, weak) UIView *qyParm_detailView;


@property (nonatomic, strong) QYCLA_MyGiftEarningModel *model;

@end

static NSString * const reuseId = @"QYCLA_MyEarningDetailCell";
@implementation QYCLA_MyEarningDetailCell

+ (instancetype)qyFunc_cellWithTableView:(UITableView *)tableView {
    
    QYCLA_MyEarningDetailCell *cell = [tableView dequeueReusableCellWithIdentifier:reuseId];
    
    if (!cell) {
        cell = [[QYCLA_MyEarningDetailCell alloc] initWithStyle:UITableViewCellStyleValue1 reuseIdentifier:reuseId];
    }
    return cell;
}

- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier {
    
    if (self = [super initWithStyle:style reuseIdentifier:reuseIdentifier]) {
        self.selectionStyle = UITableViewCellSelectionStyleNone;
        [self qyFunc_setUpCell];
        [self addLayout];
    }
    return self;
}

- (void)qyFunc_setUpCell {

    UIImageView *image = [UIImageView new];
    [self.contentView addSubview:image];
    self.qyParm_iconImage = image;
    
    UILabel *qyParm_nameLabel = [[UILabel alloc] init];
    qyParm_nameLabel.font = kGlobelRegularFont(14);
    qyParm_nameLabel.textColor = kColor(0x2b273a);
    [self.contentView addSubview:qyParm_nameLabel];
    self.qyParm_nameLabel = qyParm_nameLabel;
    
    
    UILabel *qyParm_timeLabel = [[UILabel alloc] init];
    qyParm_timeLabel.font = kGlobelRegularFont(12);
    qyParm_timeLabel.textColor = kTitleColor999;
    [self.contentView addSubview:qyParm_timeLabel];
    self.qyParm_timeLabel = qyParm_timeLabel;
    
    UILabel *detailLabel = [[UILabel alloc] init];
    detailLabel.textAlignment = NSTextAlignmentRight;
    detailLabel.font = kGlobelRegularFont(14);
    detailLabel.textColor = kColor(0x2b273a);
    [self.contentView addSubview:detailLabel];
    self.detailLabel = detailLabel;
    
    UIButton *upBut = [UIButton new];
    [upBut setImage:[QYCLA_Image qyFunc_imageNamed:kHMD("my_bill_detail_down")] forState:UIControlStateNormal];

    [upBut setImage:[QYCLA_Image qyFunc_imageNamed:kHMD("my_bill_detail_up")] forState:UIControlStateSelected];

    upBut.userInteractionEnabled = false;
    [self.contentView addSubview:upBut];
    self.showBtn = upBut;
    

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

- (void)qyFunc_setCellDataWithModel:(QYCLA_MyGiftEarningModel *)model{
    self.model = model;
    self.qyParm_nameLabel.text = model.category_name;
    self.detailLabel.text = model.dot;
    self.qyParm_timeLabel.text = [model.create_time qyFunc_returnDateFromTimeStamp];
    
    NSString *imageName;
    switch (model.category_id) {
        case YZEMyGiftEarningWithdraw:
            imageName = kHMD("my_gift_earning_withdraw");

            break;
        case YZEMyGiftEarningDynamic:
            imageName = kHMD("my_gift_earning_dynamic");

            break;
        case YZEMyGiftEarningRoom:
            imageName = kHMD("my_gift_earning_room");

            break;
        case YZEMyGiftEarningReturn:
            imageName = kHMD("my_gift_earning_return");

            break;
        case YZEMyGiftEarningExchange:
            imageName = kHMD("my_share_earning_exchange");

            break;
        case YZEMyGiftEarningSupplement:
            imageName = kHMD("my_gift_earning_supplement");

            break;
        case YZEMyGiftEarningRadioStation:
            imageName = kHMD("my_gift_earning_radioStation");

            break;
        case YZEMyGiftEarningSkillOrder:
            imageName = kHMD("my_gift_earning_skillOrder");

            break;
        default:
            imageName = kHMD("my_gift_earning_private");

            break;
    }
    

    self.qyParm_iconImage.image = [QYCLA_Image qyFunc_imageNamed:imageName];

    
    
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
                [but setTitleColor:kThemeColor forState:UIControlStateNormal];
                [but.titleLabel setFont:kGlobelRegularFont(14)];
                but.tag = i;
                [but addTarget:self action:@selector(clickShow:) forControlEvents:UIControlEventTouchUpInside];
                [self.qyParm_detailView addSubview:but];
                but.whc_CenterYToView(0, lab).whc_RightSpace(0).whc_HeightEqualView(lab).whc_Width(kScaleWidth(50));
                lab.whc_RightSpaceToView(0, but);
            }
        }
        y += kScaleWidth(5);
        self.qyParm_detailView.whc_Height(y);
    }else{
        self.qyParm_detailView.whc_Height(0);
        [self.qyParm_detailView removeAllSubviews];
    }
}


- (void)addLayout {
    
    
    self.detailLabel.whc_Height(kScaleWidth(77)).whc_RightSpace(kScaleWidth(30));
    self.showBtn.whc_RightSpace(kScaleWidth(10)).whc_Size(kScaleWidth(12), kScaleWidth(7)).whc_CenterYToView(0, self.detailLabel);
    self.qyParm_iconImage.whc_LeftSpace(kMargin16).whc_CenterYToView(0, self.showBtn).whc_Size(kScaleWidth(36), kScaleWidth(36));
    
    self.qyParm_nameLabel.whc_LeftSpaceToView(kMargin16, self.qyParm_iconImage) .whc_Height(kMargin16).whc_TopSpaceEqualView(self.qyParm_iconImage);
    self.qyParm_timeLabel.whc_LeadingSpaceEqualView(self.qyParm_nameLabel).whc_BottomSpaceEqualView(self.qyParm_iconImage);
    
    UILabel *lab = [UILabel new];
    [lab setBackgroundColor:kBackgroundColor];
    [self.contentView addSubview:lab];
    lab.whc_TopSpace(kScaleWidth(77)).whc_LeftSpace(kMargin15).whc_RightSpace(kMargin15).whc_Height(0);
    
    UIView *stackView = [UIView new];
    [self.contentView addSubview:stackView];
    stackView.whc_TopSpaceToView(0, lab).whc_LeftSpace(0).whc_RightSpace(0).whc_Height(0);
    self.qyParm_detailView = stackView;
    UILabel *lab2 = [UILabel new];
    [lab2 setBackgroundColor:kBackgroundColor];
    [self.contentView addSubview:lab2];
    lab2.whc_TopSpaceToView(0, stackView).whc_LeftSpace(0).whc_RightSpace(0).whc_Height(4);
}



@end
