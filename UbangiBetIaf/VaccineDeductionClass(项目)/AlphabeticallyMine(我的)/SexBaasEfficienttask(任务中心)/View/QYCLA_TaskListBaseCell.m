
#import "QYCLA_TaskListBaseCell.h"
#import "QYCLA_GradientButton.h"
@interface QYCLA_TaskListBaseCell ()
@property (nonatomic, weak) UIImageView *containerView;
@property (nonatomic, weak) UIImageView *iconImageView;
@property (nonatomic, weak) UILabel *titleLabel;
@property (nonatomic, weak) UILabel *qyParm_expLabel;
@property (nonatomic, weak) QYCLA_GradientButton *qyParm_oprationButton;
@property (nonatomic, strong) YZETaskCenterListModel *qyParm_listModel;

@end

static NSString * const reuseId = @"QYCLA_TaskListBaseCell";
@implementation QYCLA_TaskListBaseCell


+ (instancetype)qyFunc_cellWithTableView:(UITableView *)tableView {
    QYCLA_TaskListBaseCell *cell = [tableView dequeueReusableCellWithIdentifier:reuseId];
    
    if (!cell) {
        cell = [[QYCLA_TaskListBaseCell alloc] initWithStyle:UITableViewCellStyleValue1 reuseIdentifier:reuseId];
    }
    return cell;
}

- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier {
    
    if (self = [super initWithStyle:style reuseIdentifier:reuseIdentifier]) {
        self.selectionStyle = UITableViewCellSelectionStyleNone;
        [self yze_setCell];
    }
    return self;
    
}

- (void)yze_setCell {
    

    UIView *containerView = [[UIView alloc] init];
    containerView.layer.cornerRadius = kScaleWidth(6);
    containerView.backgroundColor = kBackgroundColor;
    
    [self.contentView addSubview:containerView];
    self.containerView = containerView;
    
    UIImageView *iconImageView = [[UIImageView alloc] init];
    iconImageView.contentMode = UIViewContentModeScaleAspectFit;
    [self.contentView addSubview:iconImageView];
    self.iconImageView = iconImageView;
    
    UILabel *titleLabel = [[UILabel alloc] init];
    titleLabel.textColor = kTitleColor222;
    titleLabel.font = kGlobelRegularFont(14);
    [self.contentView addSubview:titleLabel];
    self.titleLabel = titleLabel;
    
    
    UILabel *qyParm_expLabel = [[UILabel alloc] init];
    qyParm_expLabel.textColor = kTitleColor666;
    qyParm_expLabel.font = kGlobelRegularFont(12);
    [self.contentView addSubview:qyParm_expLabel];
    self.qyParm_expLabel = qyParm_expLabel;
    
    QYCLA_GradientButton *qyParm_oprationButton = [[QYCLA_GradientButton alloc] init];
    qyParm_oprationButton.qyParm_gradientType = YZEGradientTypeLeftToRight;
    qyParm_oprationButton.titleLabel.font = kGlobelRegularFont(10);
    [qyParm_oprationButton setTitleColor:kThemeOldColor forState:UIControlStateNormal];
    [qyParm_oprationButton addTarget:self action:@selector(buttonClick) forControlEvents:UIControlEventTouchUpInside];
    [self.contentView addSubview:qyParm_oprationButton];
    self.qyParm_oprationButton = qyParm_oprationButton;
    
    
    kCornerViewBorderRadius(qyParm_oprationButton, kScaleWidth(14), 1, kThemeOldColor);

}

- (void)qyFunc_setCellDatawithData:(YZETaskCenterListModel *)qyParm_listModel {
    self.qyParm_listModel = qyParm_listModel;
    if ([qyParm_listModel.task_flg containsString:kHMD("task_daily_recharge")]) {

        self.iconImageView.image = kIMAGEMake(kHMD("task_daily_recharge"));

    }else{
        self.iconImageView.image = kIMAGEMake(qyParm_listModel.task_flg);
    }
    
    self.titleLabel.text = qyParm_listModel.task_name;
    
    self.qyParm_expLabel.text = [NSString stringWithFormat:@"积分+%@", qyParm_listModel.task_reward_score];
    if ([qyParm_listModel.reward_flg isEqualToString:@"Y"]) {


        [self.qyParm_oprationButton setTitleColor:kTitleColor999 forState:UIControlStateNormal];
        [self.qyParm_oprationButton setTitle:@"已领取" forState:UIControlStateNormal];
        self.qyParm_oprationButton.qyParm_gradientColorArrays = @[kColor(0xffffff) , kColor(0xffffff)];
        
        self.qyParm_oprationButton.layer.borderColor = kTitleColor999.CGColor;
        self.qyParm_oprationButton.layer.borderWidth = 1;

    } else if ([qyParm_listModel.reward_flg isEqualToString:@"N"]) {


        [self.qyParm_oprationButton setTitleColor:kThemeOldColor forState:UIControlStateNormal];
        [self.qyParm_oprationButton setTitle:@"去完成" forState:UIControlStateNormal];
        self.qyParm_oprationButton.qyParm_gradientColorArrays = @[kColor(0xffffff) , kColor(0xffffff)];
        
        self.qyParm_oprationButton.layer.borderColor = kThemeOldColor.CGColor;
        self.qyParm_oprationButton.layer.borderWidth = 1;

    } else if ([qyParm_listModel.reward_flg isEqualToString:@"C"]) {


        [self.qyParm_oprationButton setTitleColor:kWhiteColor forState:UIControlStateNormal];
        [self.qyParm_oprationButton setTitle:@"领取" forState:UIControlStateNormal];
        
        self.qyParm_oprationButton.qyParm_gradientColorArrays = @[kThemeOldColor, kThemeOldColor];
        self.qyParm_oprationButton.layer.borderWidth = 0;
    }
    [self.qyParm_oprationButton setNeedsDisplay];
}


- (void)buttonClick {
    
    if (self.delegate && [self.delegate respondsToSelector:@selector(qyFunc_listCell:didClickButtonWithIndexPath:)]) {
        [self.delegate qyFunc_listCell:self didClickButtonWithIndexPath:self.indexPath];
    }
}

- (void)layoutSubviews {
    [super layoutSubviews];
    
    
    CGFloat containerViewW = kScaleWidth(343);
    CGFloat containerViewH = kScaleWidth(76);
    CGFloat containerViewX = (self.width - containerViewW) * 0.5;
    CGFloat containerViewY = (self.height - containerViewH) * 0.5;
    self.containerView.frame = CGRectMake(containerViewX, containerViewY, containerViewW, containerViewH);
    
    CGFloat iconImageViewW = kScaleWidth(36);
    CGFloat iconImageViewH = kScaleWidth(36);
    CGFloat iconImageViewX = kScaleWidth(32);
    CGFloat iconImageViewY = (self.height - iconImageViewH) * 0.5;
    self.iconImageView.frame = CGRectMake(iconImageViewX, iconImageViewY, iconImageViewW, iconImageViewH);
    
    CGFloat titleLabelH = kScaleWidth(16);
    CGFloat expLabelH = kScaleWidth(13);
    CGFloat margin = 3;
    
    CGFloat titleLabelX = self.iconImageView.right + kScaleWidth(10);
    CGFloat titleLabelY = iconImageViewY - kScaleWidth(3);
    
    CGFloat titleLabelW = kScaleWidth(200);
    self.titleLabel.frame = CGRectMake(titleLabelX, titleLabelY, titleLabelW, titleLabelH);
    
    
    CGFloat expLabelX = titleLabelX;
    CGFloat expLabelY = iconImageViewY + kScaleWidth(20);
    CGFloat expLabelW = titleLabelW;
    self.qyParm_expLabel.frame = CGRectMake(expLabelX, expLabelY, expLabelW, expLabelH);
    
    
    CGFloat oprationButtonW = kScaleWidth(54);
    CGFloat oprationButtonH = kScaleWidth(28);
    CGFloat oprationButtonX = self.width - oprationButtonW - kScaleWidth(30);
    CGFloat oprationButtonY = (self.height - oprationButtonH) * 0.5;
    self.qyParm_oprationButton.frame = CGRectMake(oprationButtonX, oprationButtonY, oprationButtonW, oprationButtonH);
}

@end
