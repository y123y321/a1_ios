
#import "QYCLA_PartyGameListEditCell.h"
#import "WHC_AutoLayout.h"



@interface QYCLA_PartyGameListEditCell()



@end


static NSString *const reuseId = @"QYCLA_PartyGameListEditCell";

@implementation QYCLA_PartyGameListEditCell

+ (instancetype)qyFunc_cellWithTableView:(UITableView *)tableView {
    QYCLA_PartyGameListEditCell *cell = [tableView dequeueReusableCellWithIdentifier:reuseId];
    if (!cell) {
        cell = [[QYCLA_PartyGameListEditCell alloc] initWithStyle:UITableViewCellStyleValue1 reuseIdentifier:reuseId];
    }
    return cell;
}

- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier {
    
    if (self = [super initWithStyle:style reuseIdentifier:reuseIdentifier]) {
        self.selectionStyle = UITableViewCellSelectionStyleNone;
        [self qyFunc_setUpCell];
    }
    return self;
}

- (void)qyFunc_setUpCell {
    UIView *view = [UIView new];
    view.backgroundColor = kRGBColor(0xEDEDED, 0.2);
    [self.contentView addSubview:view];
    self.qyParm_bgView = view;
    
    UISwitch *qyParm_switchBtn = [[UISwitch alloc] init];
    [view addSubview:qyParm_switchBtn];
    self.qyParm_switchBtn = qyParm_switchBtn;
    qyParm_switchBtn.whc_RightSpace(kMargin16).whc_TopSpace(kMargin15);
    
    UILabel *titleLabel = [[UILabel alloc] init];
    titleLabel.font = kGlobelRegularFont(14);
    titleLabel.textColor = kTitleColor222;
    [view addSubview:titleLabel];
    self.titleLabel = titleLabel;
    
    UILabel *titleLabel2 = [[UILabel alloc] init];
    titleLabel2.font = kGlobelRegularFont(12);
    titleLabel2.textColor = kTitleColor999;
    titleLabel2.numberOfLines = 0;
    [view addSubview:titleLabel2];
    self.titleLabel2 = titleLabel2;
    
    UIButton *btn = [UIButton new];
    [btn setImage:kIMAGEMake(kHMD("room_game_normal")) forState:UIControlStateNormal];

    [btn setImage:kIMAGEMake(kHMD("room_game_selected")) forState:UIControlStateSelected];

    [btn setTitle:@" " forState:UIControlStateNormal];



    self.qyParm_deleteBtn = btn;
    [view addSubview:btn];
    btn.whc_LeftSpace(kMargin16).whc_CenterYToView(0, qyParm_switchBtn).whc_Width(kScaleWidth(20));
    
    titleLabel.whc_LeftSpaceToView(0, btn).whc_RightSpaceToView(3, qyParm_switchBtn).whc_CenterYToView(0, qyParm_switchBtn);
    
    titleLabel2.whc_LeftSpace(kMargin16).whc_RightSpace(kMargin15).whc_TopSpaceToView(8, titleLabel).whc_HeightAuto();
    view.whc_CenterX(0).whc_TopSpace(kScaleWidth(8)).whc_Width(kScaleWidth(345)).whc_BottomSpaceEqualViewOffset(titleLabel2, -kMargin16);
    
    titleLabel.text = kHMD("dasdasdaskjdhaskjhdasda");

    titleLabel2.text = kHMD("dasdasdaskjdhaskjhdasdadasdasdaskjdhaskjhdasdadasdasdaskjdhaskjhdasdadasdasdaskjdhaskjhdasdadasdasdaskjdhaskjhdasdadasdasdaskjdhaskjhdasdadasdasdaskjdhaskjhdasdadasdasdaskjdhaskjhdasda");

}




- (void)layoutSubviews{
    [super layoutSubviews];
    [self.qyParm_bgView qyFunc_cornerAllCornersWithCornerRadius:kScaleWidth(6)];
    

}



- (void)setSelected:(BOOL)selected animated:(BOOL)animated {
    [super setSelected:selected animated:animated];

}

@end
