
#import "QYCLA_VoiceRoomTotalHeaderBaseView.h"

@interface QYCLA_VoiceRoomTotalHeaderBaseView ()

@property (nonatomic, weak) UIImageView *qyParm_backgroundImageView;
@property (nonatomic, weak) UILabel *titleLabel;
@property (nonatomic, weak) UILabel *detailLabel;


@property (nonatomic, weak) UILabel *detailLabel2;
@property (nonatomic, weak) UILabel *detailLabel3;

@end

@implementation QYCLA_VoiceRoomTotalHeaderBaseView

- (instancetype)init {
    
    if (self = [super init]) {
        [self qyFunc_setUpView];
    }
    return self;
}

- (void)qyFunc_setUpView {
    
    UIImageView *qyParm_backgroundImageView = [[UIImageView alloc] init];
    qyParm_backgroundImageView.image = [QYCLA_Image qyFunc_imageNamed:kHMD("my_exchange_background")];
    
    [self addSubview:qyParm_backgroundImageView];
    self.qyParm_backgroundImageView = qyParm_backgroundImageView;
    
    
    UILabel *titleLabel = [[UILabel alloc] init];
    titleLabel.textColor = kColor(0xFFFFFF);
    titleLabel.font = kGlobelMediumFont(13);
    titleLabel.text = @"总流水";
    titleLabel.textAlignment = NSTextAlignmentCenter;
    [self addSubview:titleLabel];
    self.titleLabel = titleLabel;
    
    
    UILabel *detailLabel = [[UILabel alloc] init];
    detailLabel.textColor = kColor(0xFFFFFF);
    detailLabel.font = kGlobelMediumFont(25);
    detailLabel.textAlignment = NSTextAlignmentCenter;
    [self addSubview:detailLabel];
    self.detailLabel = detailLabel;
    
    
    UILabel *lab2 = [UILabel new];
    lab2.numberOfLines = 0;
    lab2.textAlignment = NSTextAlignmentCenter;
    [self addSubview:lab2];
    self.detailLabel2 = lab2;
    [lab2 mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerY.offset(0);
        make.centerX.mas_equalTo(self).multipliedBy(0.5);
    }];
    
    UILabel *lab3 = [UILabel new];
    lab3.numberOfLines = 0;
    lab3.textAlignment = NSTextAlignmentCenter;
    [self addSubview:lab3];
    self.detailLabel3 = lab3;
    [lab3 mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerY.offset(0);
        make.centerX.mas_equalTo(self).multipliedBy(1.5);
    }];
    
    self.detailLabel2.hidden = self.detailLabel3.hidden = true;
}

- (void)qyFunc_updateDetailWithTotal:(NSString *)qyParm_total {
    
    self.detailLabel.text = qyParm_total;
    
}


- (void)qyFunc_updateDetailWithHour:(NSString *)qyParm_hour people:(NSString *)people{
    NSMutableAttributedString *str1 = [QYCLA_YZEGlobalTool qyFunc_markString:@"本小时流水\n" color:kColor(0xFFFFFF) font:kGlobelMediumFont(13)];
    
    [str1 appendAttributedString:[QYCLA_YZEGlobalTool qyFunc_markString:qyParm_hour color:kColor(0xFFFFFF) font:kGlobelMediumFont(25)]];
    
    self.detailLabel2.attributedText = str1;
    
    NSMutableAttributedString *str22 = [QYCLA_YZEGlobalTool qyFunc_markString:@"进房人次\n" color:kColor(0xFFFFFF) font:kGlobelMediumFont(13)];
    [str22 appendAttributedString:[QYCLA_YZEGlobalTool qyFunc_markString:people color:kColor(0xFFFFFF) font:kGlobelMediumFont(25)]];
    self.detailLabel3.attributedText = str22;

    
    
}


- (void)qyFunc_updateShow:(BOOL)isHour{
    self.detailLabel2.hidden = self.detailLabel3.hidden = !isHour;
    self.detailLabel.hidden = self.titleLabel.hidden = isHour;
}


- (void)layoutSubviews {
    [super layoutSubviews];
    
    
    CGFloat containerViewX = 0;
    CGFloat containerViewY = 0;
    CGFloat containerViewW = self.width - containerViewX * 2;
    CGFloat containerViewH = self.height;
    self.qyParm_backgroundImageView.frame = CGRectMake(containerViewX, containerViewY, containerViewW, containerViewH);
    
    
    
    CGFloat titleLabelH = kScaleWidth(15);
    CGFloat detailLabelH = kScaleWidth(23);
    CGFloat margin = kScaleWidth(7);
    
    CGFloat titleLabelX = 0;
    CGFloat titleLabelY = (containerViewH - (titleLabelH + detailLabelH + margin)) * 0.5;
    CGFloat titleLabelW = containerViewW - titleLabelX * 2;
    self.titleLabel.frame = CGRectMake(titleLabelX, titleLabelY, titleLabelW, titleLabelH);
    
    CGFloat detailLabelX = titleLabelX;
    CGFloat detailLabelY = self.titleLabel.bottom + margin;
    CGFloat detailLabelW = titleLabelW;
    self.detailLabel.frame = CGRectMake(detailLabelX, detailLabelY, detailLabelW, detailLabelH);
}

@end
