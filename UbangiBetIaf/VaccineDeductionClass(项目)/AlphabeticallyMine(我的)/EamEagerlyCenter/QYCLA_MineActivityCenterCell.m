
#import "QYCLA_MineActivityCenterCell.h"
#import "WHC_AutoLayout.h"
#import "QYCLA_ActivityView.h"



@interface QYCLA_MineActivityCenterCell()

@property(nonatomic, strong) UILabel *qyParm_timeLab;
@property(nonatomic, strong) UILabel *qyParm_detailLab;
@property(nonatomic, strong) UIImageView *qyParm_activityImg;
@property(nonatomic, strong) UILabel *qyParm_rightLab;


@property(nonatomic, strong) UIView *qyParm_endView;
@property(nonatomic, strong) UILabel *qyParm_endLab;
@end

@implementation QYCLA_MineActivityCenterCell


- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier {
    if (self = [super initWithStyle:style reuseIdentifier:reuseIdentifier]) {
        [self setupView];
        self.backgroundColor = kBackgroundColor;
    }
    return self;
}

- (void)layoutSubviews {
    [super layoutSubviews];
    if ([self viewWithTag:888]) {
        [[self viewWithTag:888] qyFunc_cornerAllCornersWithCornerRadius:9];
    }
    [self.qyParm_endLab updateCornerRadius:^(QQCorner *corner) {
        corner.radius = QQRadiusMake(8, 0, 0,8);
    }];
}

- (void)setupView {
    UIView *contentView = [UIView new];
    contentView.tag = 888;
    [self.contentView addSubview:contentView];
    contentView.backgroundColor = [UIColor whiteColor];
    UILabel *qyParm_timeLab = [UILabel new];
    self.qyParm_timeLab = qyParm_timeLab;
    qyParm_timeLab.textColor = kTitleColor999;
    qyParm_timeLab.font = kGlobelRegularFont(12);
    [self.contentView addSubview:qyParm_timeLab];

    UILabel *timeLab2 = [UILabel new];
    self.qyParm_detailLab = timeLab2;
    timeLab2.textColor = kTitleColor222;
    timeLab2.font = kGlobelRegularFont(14);

    UILabel *timeLab3 = [UILabel new];
    timeLab3.textColor = kColor(0x54A0FF);
    timeLab3.font = kGlobelRegularFont(14);
    timeLab3.text = @"查看详情";
    self.qyParm_rightLab = timeLab3;
    timeLab3.font = kGlobelRegularFont(14);

    UIImageView *img = [UIImageView new];
    img.contentMode =  UIViewContentModeScaleAspectFill;
    self.qyParm_activityImg = img;
    contentView.whc_Size(kScaleWidth(343), kScaleWidth(127)).whc_CenterX(0).whc_CenterY(0);
    
    qyParm_timeLab.whc_CenterX(0).whc_TopSpaceToView(0, contentView).whc_Height(40);

    [contentView addSubview:timeLab2];
    [contentView addSubview:timeLab3];
    [contentView addSubview:img];
    img.whc_TopSpace(0).whc_LeftSpace(0).whc_RightSpace(0).whc_Height(kScaleWidth(80));
    timeLab2.whc_LeftSpace(kMargin15).whc_TopSpaceToView(0, img).whc_BottomSpace(0);
    timeLab3.whc_RightSpace(kMargin15).whc_CenterYToView(0,timeLab2);
    
    
    UIView *view5= [UIView new];
    self.qyParm_endView = view5;
    view5.backgroundColor = kRGBColor(0x000000, 0.3);
    [contentView addSubview:view5];

    UILabel *endlab = [UILabel new];
    endlab.backgroundColor = [UIColor whiteColor];
    endlab.textAlignment = NSTextAlignmentCenter;
    [view5 addSubview:endlab];
    self.qyParm_endLab = endlab;
    [view5 whc_AutoSize:0 top:0 right:0 bottom:0];
    endlab.whc_LeftSpace(10).whc_TopSpace(10).whc_Size(52, 16);
    
    UILabel *lab5 = [UILabel new];
    lab5.font = kGlobelRegularFont(12);
    lab5.text = @"已结束";
    lab5.textColor = kRed2Color;
    [view5 addSubview:lab5];
    lab5.whc_CenterToView(CGPointZero, endlab);
}


- (void)setCellModel:(YZEActivityModel *)model{
    [self.qyParm_activityImg qyFunc_setImageWithUrl:model.activity_in_list_img];
    
    NSString *time = [model.activity_start_time qyFunc_returnYueRiDateFromTimeStamp];
    NSString *time2 = [model.activity_end_time qyFunc_returnYueRiDateFromTimeStamp];
    NSString *str = [NSString stringWithFormat:@"%@-%@",time,time2];
    self.qyParm_detailLab.text = str;
    
    NSString *now = [NSString qyFunc_getCurrentTimeStamp];
    if (model.activity_end_time.integerValue < now.integerValue) {
        self.qyParm_endView.hidden = false;
    }else{
        self.qyParm_endView.hidden = true;
    }
}



- (void)awakeFromNib {
    [super awakeFromNib];
}

- (void)setSelected:(BOOL)selected animated:(BOOL)animated {
    [super setSelected:selected animated:animated];

}

@end
