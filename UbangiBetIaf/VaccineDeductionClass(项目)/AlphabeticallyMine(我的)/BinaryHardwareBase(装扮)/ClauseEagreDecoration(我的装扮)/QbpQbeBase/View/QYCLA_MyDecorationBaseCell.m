
#import "QYCLA_MyDecorationBaseCell.h"
#import "QYCLA_GradientLabel.h"

#import "WHC_AutoLayout.h"

@interface YZEMyDecorationEntranceCell ()
@property (nonatomic, weak) UIImageView *cardView;
@property (nonatomic, weak) UIView *containerView;
@property (nonatomic, weak) UIImageView *iconImageView;
@property (nonatomic, weak) UILabel *qyParm_nameLabel;
@property (nonatomic, weak) UILabel *qyParm_timeLabel;
@property (nonatomic, weak) UIButton *qyParm_typeLabel;
@property (nonatomic, weak) UIImageView *arrowImageView;

@property (nonatomic, weak) UILabel *titleLabel;
@property (nonatomic, weak) UILabel *qyParm_moreLabel;

@end

@implementation YZEMyDecorationEntranceCell

static NSString *const reuseId2 = @"YZEMyDecorationEntranceCell";
+ (instancetype)qyFunc_cellWithTableView:(UITableView *)tableView {
    
    YZEMyDecorationEntranceCell *cell = [tableView dequeueReusableCellWithIdentifier:reuseId2];
    
    if (!cell) {
        cell = [[YZEMyDecorationEntranceCell alloc] initWithStyle:UITableViewCellStyleValue1 reuseIdentifier:reuseId2];
    }
    
    return cell;
}

- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier {
    
    if (self = [super initWithStyle:style reuseIdentifier:reuseIdentifier]) {
        self.backgroundColor = kColor(0xffffff);
        self.selectionStyle = UITableViewCellSelectionStyleNone;
        [self qyFunc_setUpCell];
        [self addLayout];
    }
    return self;
}

- (void)qyFunc_setUpCell {
    
    UIImageView *cardView = [[UIImageView alloc] init];
    cardView.image = [kHMD("home_page_base_card") qyFunc_defaultCapInsetsResizableImage];

    cardView.contentMode = UIViewContentModeScaleAspectFill;
    [self.contentView addSubview:cardView];
    self.cardView = cardView;
    self.cardView.hidden = true;
    
    UIView *containerView = [[UIView alloc] init];
    containerView.backgroundColor = kColor(0xffffff);
    [self.contentView addSubview:containerView];
    self.containerView = containerView;
    
    UIImageView *iconImageView = [[UIImageView alloc] init];
    iconImageView.backgroundColor = kColor(0xffffff);
    iconImageView.contentMode = UIViewContentModeScaleAspectFit;
    [containerView addSubview:iconImageView];
    self.iconImageView = iconImageView;
    
    UILabel *qyParm_nameLabel = [[UILabel alloc] init];
    qyParm_nameLabel.textColor = kTitleColor222;
    qyParm_nameLabel.font = kGlobelRegularFont(16);
    [containerView addSubview:qyParm_nameLabel];
    self.qyParm_nameLabel = qyParm_nameLabel;
    
    
    UILabel *qyParm_timeLabel = [[UILabel alloc] init];
    qyParm_timeLabel.textColor = kTitleColor999;
    qyParm_timeLabel.font = kGlobelRegularFont(12);
    [containerView addSubview:qyParm_timeLabel];
    self.qyParm_timeLabel = qyParm_timeLabel;
    
    UILabel *titleLabel = [[UILabel alloc] init];
    titleLabel.textColor = kTitleColor222;
    titleLabel.font = kGlobelRegularFont(16);
    [containerView addSubview:titleLabel];
    self.titleLabel = titleLabel;
    UILabel *qyParm_moreLabel = [[UILabel alloc] init];
    qyParm_moreLabel.textColor = kTitleColor999;
    qyParm_moreLabel.font = kGlobelRegularFont(12);
    [qyParm_moreLabel setText:@"查看更多"];
    [containerView addSubview:qyParm_moreLabel];
    self.qyParm_moreLabel = qyParm_moreLabel;
    UIButton *qyParm_typeLabel = [[UIButton alloc] init];
    [qyParm_typeLabel.titleLabel setFont:kGlobelRegularFont(9)];
    [qyParm_typeLabel setTitleColor:kColor(0xffffff) forState:UIControlStateNormal];
    [containerView addSubview:qyParm_typeLabel];
    self.qyParm_typeLabel = qyParm_typeLabel;
    
    
    UIImageView *arrowImageView = [[UIImageView alloc] init];
    arrowImageView.image = [QYCLA_Image qyFunc_imageNamed:kHMD("fill_information_arrow")];

    [containerView addSubview:arrowImageView];
    self.arrowImageView = arrowImageView;
}

- (void)addLayout {
    [_containerView whc_AutoSize:0 top:0 right:0 bottom:0];
    
    _titleLabel.whc_LeftSpace(kMargin15).whc_TopSpace(kMargin15);
    _iconImageView.whc_Size(kScaleWidth(328), kScaleWidth(145)).whc_TopSpaceToView(kMargin15, _titleLabel).whc_CenterX(0);
    _qyParm_typeLabel.whc_TopSpaceToView(kMargin15, _titleLabel).whc_LeftSpaceEqualViewOffset(_iconImageView, 0) .whc_Size(kScaleWidth(40), kScaleWidth(18));
    
    
    _arrowImageView.whc_RightSpace(kMargin16).whc_Size(kScaleWidth(7), kScaleWidth(12.5)).whc_TopSpaceToView(30, _iconImageView);
    _qyParm_moreLabel.whc_RightSpaceToView(6, _arrowImageView).whc_CenterYToView(0, _arrowImageView);
    
    _qyParm_nameLabel.whc_LeftSpaceEqualViewOffset(_iconImageView, 3).whc_TopSpaceToView(kScaleWidth(12), _iconImageView);
    _qyParm_timeLabel.whc_LeftSpaceEqualViewOffset(_iconImageView, 3).whc_TopSpaceToView(kScaleWidth(8), _qyParm_nameLabel);
    
    
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.02 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        [self.qyParm_typeLabel setBackgroundImage:[UIImage imageWithGradualChangingColor:^(QQGradualChangingColor *graColor) {
            graColor.fromColor = kThemeColor2;
            graColor.toColor = kThemeColor3;
            graColor.type = QQGradualChangeTypeLeftToRight;
        } size:self.qyParm_typeLabel.bounds.size cornerRadius:QQRadiusMake(kScaleWidth(3), kScaleWidth(0), kScaleWidth(0), kScaleWidth(3))] forState:UIControlStateNormal];
        [self.iconImageView qyFunc_cornerAllCornersWithCornerRadius:kScaleWidth(3)];
        
    });
}

- (void)qyFunc_setCellDataWithModel:(QYCLA_MyDecorationBaseModel *)model {
    switch (model.type) {
        case YZEMyDecorationBaseAvatar:
            [self.titleLabel setText:@"头饰"];
            break;
        case YZEMyDecorationBaseMounts:
            [self.titleLabel setText:@"座驾"];
            break;
        case YZEMyDecorationBaseBubble:
            [self.titleLabel setText:@"气泡"];
            break;
        case YZEMyDecorationBaseSound:
            [self.titleLabel setText:@"光波"];
            break;
        case YZEMyDecorationBaseEntrance:
            [self.titleLabel setText:@"入场特效"];
            break;
        case YZEMyDecorationBaseTitle:
            [self.titleLabel setText:@"头衔"];
            break;
        default:
            break;
    }
    
    [self.qyParm_typeLabel setTitle:model.typeTitle forState:UIControlStateNormal];
    
    self.qyParm_nameLabel.text = model.ornament_name;
    
    if (model.ornament_id.isNotBlank && ![model.ornament_id isEqualToString:@"0"]) {




        
        self.qyParm_timeLabel.textColor = kRed2Color;
        
        if ([model.ornament_expire_time integerValue] < 0) {
            self.qyParm_timeLabel.text = model.show_time;
        } else {
            self.qyParm_timeLabel.text = [NSString stringWithFormat:@"%@天后过期", model.show_time];
        }
        
        
        
        
        
        [self.iconImageView qyFunc_setImageWithUrl:model.ornament_static_img];
        
    } else {
        
        self.iconImageView.image = [QYCLA_Image qyFunc_imageNamed:model.defaultImage];
        
        self.qyParm_timeLabel.textColor = kTitleColor999;
        
        self.qyParm_timeLabel.text = model.show_time;
    }
}
- (void)layoutSubviews {
    [super layoutSubviews];
}


@end

@interface QYCLA_MyDecorationBaseCell ()

@property (nonatomic, weak) UIImageView *cardView;
@property (nonatomic, weak) UIView *containerView;
@property (nonatomic, weak) UIImageView *iconImageView;
@property (nonatomic, weak) UILabel *qyParm_nameLabel;
@property (nonatomic, weak) UILabel *qyParm_timeLabel;
@property (nonatomic, weak) UIButton *qyParm_typeLabel;
@property (nonatomic, weak) UIImageView *arrowImageView;

@property (nonatomic, weak) UILabel *titleLabel;
@property (nonatomic, weak) UILabel *qyParm_moreLabel;

@end

@implementation QYCLA_MyDecorationBaseCell

static NSString *const reuseId = @"QYCLA_MyDecorationBaseCell";
+ (instancetype)qyFunc_cellWithTableView:(UITableView *)tableView {
    
    QYCLA_MyDecorationBaseCell *cell = [tableView dequeueReusableCellWithIdentifier:reuseId];
    
    if (!cell) {
        cell = [[QYCLA_MyDecorationBaseCell alloc] initWithStyle:UITableViewCellStyleValue1 reuseIdentifier:reuseId];
    }
    
    return cell;
}

- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier {
    
    if (self = [super initWithStyle:style reuseIdentifier:reuseIdentifier]) {
        self.backgroundColor = kColor(0xffffff);
        self.selectionStyle = UITableViewCellSelectionStyleNone;
        [self qyFunc_setUpCell];
        [self addLayout];
    }
    return self;
}

- (void)qyFunc_setUpCell {
    
    UIImageView *cardView = [[UIImageView alloc] init];
    cardView.image = [kHMD("home_page_base_card") qyFunc_defaultCapInsetsResizableImage];

    [self.contentView addSubview:cardView];
    self.cardView = cardView;
    self.cardView.hidden = true;
    
    UIView *containerView = [[UIView alloc] init];
    containerView.backgroundColor = kColor(0xffffff);
    [self.contentView addSubview:containerView];
    self.containerView = containerView;
    
    UIImageView *iconImageView = [[UIImageView alloc] init];
    iconImageView.backgroundColor = kColor(0xf4f5fa);
    [containerView addSubview:iconImageView];
    self.iconImageView = iconImageView;
    
    UILabel *qyParm_nameLabel = [[UILabel alloc] init];
    qyParm_nameLabel.textColor = kTitleColor222;
    qyParm_nameLabel.font = kGlobelRegularFont(16);
    [containerView addSubview:qyParm_nameLabel];
    self.qyParm_nameLabel = qyParm_nameLabel;
    
    
    UILabel *qyParm_timeLabel = [[UILabel alloc] init];
    qyParm_timeLabel.textColor = kTitleColor999;
    qyParm_timeLabel.font = kGlobelRegularFont(12);
    [containerView addSubview:qyParm_timeLabel];
    self.qyParm_timeLabel = qyParm_timeLabel;
    
    UILabel *titleLabel = [[UILabel alloc] init];
    titleLabel.textColor = kTitleColor222;
    titleLabel.font = kGlobelRegularFont(16);
    [containerView addSubview:titleLabel];
    self.titleLabel = titleLabel;
    UILabel *qyParm_moreLabel = [[UILabel alloc] init];
    qyParm_moreLabel.textColor = kTitleColor999;
    qyParm_moreLabel.font = kGlobelRegularFont(12);
    [qyParm_moreLabel setText:@"查看更多"];
    [containerView addSubview:qyParm_moreLabel];
    self.qyParm_moreLabel = qyParm_moreLabel;
    
    
    UIButton *qyParm_typeLabel = [[UIButton alloc] init];
    [qyParm_typeLabel.titleLabel setFont:kGlobelRegularFont(9)];
    [qyParm_typeLabel setTitleColor:kColor(0xffffff) forState:UIControlStateNormal];
    [containerView addSubview:qyParm_typeLabel];
    self.qyParm_typeLabel = qyParm_typeLabel;
    
    
    UIImageView *arrowImageView = [[UIImageView alloc] init];
    arrowImageView.image = [QYCLA_Image qyFunc_imageNamed:kHMD("fill_information_arrow")];

    [containerView addSubview:arrowImageView];
    self.arrowImageView = arrowImageView;
}

- (void)addLayout {
    [_containerView whc_AutoSize:0 top:0 right:0 bottom:0];
    _titleLabel.whc_LeftSpace(kMargin15).whc_TopSpace(kMargin15);
    _iconImageView.whc_Size(kScaleWidth(100), kScaleWidth(100)).whc_TopSpaceToView(kMargin15, _titleLabel).whc_LeftSpace(kScaleWidth(30));
    _qyParm_typeLabel.whc_TopSpaceToView(kMargin15, _titleLabel).whc_LeftSpace(kScaleWidth(30)).whc_Size(kScaleWidth(40), kScaleWidth(18));
    
    _arrowImageView.whc_RightSpace(kMargin16).whc_Size(kScaleWidth(7), kScaleWidth(12.5)).whc_CenterYToView(0, _iconImageView);
    _qyParm_moreLabel.whc_RightSpaceToView(6, _arrowImageView).whc_CenterYToView(0, _arrowImageView);
    _qyParm_nameLabel.whc_LeftSpaceToView(kMargin20, _iconImageView).whc_CenterYToView(-20, _iconImageView);
    _qyParm_timeLabel.whc_LeftSpaceToView(kMargin20, _iconImageView).whc_TopSpaceToView(kScaleWidth(8), _qyParm_nameLabel);
    
    
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.02 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        [self.qyParm_typeLabel setBackgroundImage:[UIImage imageWithGradualChangingColor:^(QQGradualChangingColor *graColor) {
            graColor.fromColor = kThemeColor2;
            graColor.toColor = kThemeColor3;
            graColor.type = QQGradualChangeTypeLeftToRight;
        } size:self.qyParm_typeLabel.bounds.size cornerRadius:QQRadiusMake(kScaleWidth(3), kScaleWidth(0), kScaleWidth(0), kScaleWidth(3))] forState:UIControlStateNormal];
        [self.iconImageView qyFunc_cornerAllCornersWithCornerRadius:kScaleWidth(3)];
        
    });
}

- (void)qyFunc_setCellDataWithModel:(QYCLA_MyDecorationBaseModel *)model {
    switch (model.type) {
        case YZEMyDecorationBaseAvatar:
            [self.titleLabel setText:@"头饰"];
            break;
        case YZEMyDecorationBaseMounts:
            [self.titleLabel setText:@"座驾"];
            break;
        case YZEMyDecorationBaseBubble:
            [self.titleLabel setText:@"气泡"];
            break;
        case YZEMyDecorationBaseSound:
            [self.titleLabel setText:@"光波"];
            break;
        case YZEMyDecorationBaseEntrance:
            [self.titleLabel setText:@"入场特效"];
            break;
        case YZEMyDecorationBaseUserPorfile:
            [self.titleLabel setText:@"主页特效"];
            break;
        case YZEMyDecorationBaseTitle:
            [self.titleLabel setText:@"头衔"];
            break;
        default:
            break;
    }
    
    [self.qyParm_typeLabel setTitle:model.typeTitle forState:UIControlStateNormal];
    
    self.qyParm_nameLabel.text = model.ornament_name;
    
    if (model.ornament_id.isNotBlank && ![model.ornament_id isEqualToString:@"0"]) {




        
        UIColor *defaultColor = kTitleColor999;
        
        if ([model.ornament_expire_time integerValue] < 0) {
            self.qyParm_timeLabel.text = kstrForMat(model.show_time, @"有效");
        } else {
            self.qyParm_timeLabel.text = [NSString stringWithFormat:@"%@后过期", model.show_time];
            defaultColor = kRed2Color;
        }
        
        self.qyParm_timeLabel.textColor = defaultColor;
        
        [self.iconImageView qyFunc_setImageWithUrl:model.ornament_static_img];
        
        
    } else {
        
        self.iconImageView.image = [QYCLA_Image qyFunc_imageNamed:model.defaultImage];
        
        self.qyParm_timeLabel.textColor = kTitleColor999;
        
        self.qyParm_timeLabel.text = model.show_time;
    }
    
    
}


- (void)layoutSubviews {
    [super layoutSubviews];
    
}


@end
