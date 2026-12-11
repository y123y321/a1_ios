
#import "QYCLA_TeanagerTipsView.h"
#import "AppDelegate.h"
#import "QYCLA_OpenTeanagerModeController.h"
#import "QYCLA_CloseTeanagerModeController.h"
#import "NSDate+Extension.h"

#import "WHC_AutoLayout.h"

@interface QYCLA_TeanagerTipsView ()
@property (nonatomic, weak) UIView *containerView;
@property (nonatomic, weak) UIView *contentView;
@property (nonatomic, weak) UIImageView *iconImageView;
@property (nonatomic, weak) UILabel *titleLabel;
@property (nonatomic, weak) UILabel *detailLabel;
@property (nonatomic, weak) UIButton *qyParm_enterButton;
@property (nonatomic, weak) UIButton *qyParm_knowButton;
@end

@implementation QYCLA_TeanagerTipsView

+ (instancetype)qyParm_tipsView {
    
    NSString *todayFirstOpenTime = [QYCLA_UserDefaults qyFunc_getTodayFirstOpenAppTime];
    
    NSString *currentTime = [NSString qyFunc_getCurrentTimeStamp];
    
    if ([self qyFunc_compareTimeWithCurrentTime:currentTime firstOpenTime:todayFirstOpenTime] && todayFirstOpenTime.isNotBlank) {

        return nil;
    }
    
    [QYCLA_UserDefaults qyFunc_storeTodayFirstOpenAppTime:currentTime];
    
    QYCLA_TeanagerTipsView *view = [[QYCLA_TeanagerTipsView alloc] initWithFrame:[UIScreen mainScreen].bounds];
    
    return view;
    
}

+ (BOOL)qyFunc_compareTimeWithCurrentTime:(NSString *)currentTime firstOpenTime:(NSString *)firstOpenTime {
    
    static NSDateFormatter *formatter;
    
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        
        formatter = [[NSDateFormatter alloc] init];
        
        [formatter setDateStyle:NSDateFormatterMediumStyle];
        
        [formatter setTimeStyle:NSDateFormatterShortStyle];
        
        [formatter setDateFormat:kHMD("YYYY-MM-dd hh:mm:ss")]; 

        
        NSTimeZone *timeZone = [NSTimeZone timeZoneWithName:@"Asia/Beijing"];


        
        [formatter setTimeZone:timeZone];
    });
    
    
    NSDate *createDate = [NSDate dateWithTimeIntervalSince1970:[firstOpenTime integerValue]];
    
    
    NSDate *now = [NSDate dateWithTimeIntervalSince1970:[currentTime integerValue]];;
    
    NSCalendar *calendar = [NSCalendar currentCalendar];
    NSCalendarUnit unit = NSCalendarUnitYear | NSCalendarUnitMonth | NSCalendarUnitDay | NSCalendarUnitHour | NSCalendarUnitMinute | NSCalendarUnitSecond;
    NSDateComponents *cmps = [calendar components:unit fromDate:createDate toDate:now options:0];
    
    kLog(@"--cmps.year=%ld===cmps.day=%ld===cmps.minute=%ld====cmps.second=%ld", cmps.year, cmps.day, cmps.minute, cmps.second);
    
    if (cmps.day < 0) {
        return YES;
    } else {
        if ([createDate qyFunc_isToday]) {
            return YES;
        } else {
            return NO;
        }
    }
}

- (instancetype)initWithFrame:(CGRect)frame {
    
    if (self = [super initWithFrame:frame]) {
        
        
        
        [self qyFunc_setUpView];
        
        [self qyFunc_showView];
    }
    return self;
}

- (void)qyFunc_setUpView {
    
    
    UIView *containerView = [[UIView alloc] init];
    containerView.width = kScaleWidth(280);
    containerView.left = (self.width - containerView.width) * 0.5;
    containerView.height = kScaleWidth(325);
    containerView.top = (self.height - containerView.height) * 0.5;
    [self addSubview:containerView];
    self.containerView = containerView;
    
    QYCLA_GradientView *contentView = [[QYCLA_GradientView alloc] init];
    contentView.qyParm_gradientType = YZEGradientTypeTopToBottom;
    contentView.qyParm_gradientColorArrays = @[kColor(0x99F3BE),kColor(0xFFFFFF)];
    contentView.backgroundColor = kColor(0xffffff);
    [containerView addSubview:contentView];
    self.contentView = contentView;
    
    UIImageView *iconImageView = [[UIImageView alloc] init];
    iconImageView.image = [QYCLA_Image qyFunc_imageNamed:@"teenager_icon"];

    [self.containerView addSubview:iconImageView];
    self.iconImageView = iconImageView;
    
    
    iconImageView.whc_CenterXToView(0, contentView).whc_TopSpaceEqualViewOffset(contentView, -kScaleWidth(84)).whc_SizeWH(kScaleWidth(160));
    

    
    UILabel *titleLabel = [[UILabel alloc] init];
    titleLabel.text = @"青少年模式";
    titleLabel.textColor = kColor(0x181818);
    titleLabel.font = kGlobelMediumFont(18);
    titleLabel.textAlignment = NSTextAlignmentCenter;
    [contentView addSubview:titleLabel];
    self.titleLabel = titleLabel;
    
    UILabel *detailLabel = [[UILabel alloc] init];
    detailLabel.numberOfLines = 0;
    detailLabel.text = @"为呵护未成年健康成长，推出青少年模式，该模式下无法充值和送礼.请监护人主动选择，并设置监护密码";
    detailLabel.textColor = kColor(0x333333);
    detailLabel.font = kGlobelRegularFont(14);
    detailLabel.textAlignment = NSTextAlignmentCenter;
    [contentView addSubview:detailLabel];
    self.detailLabel = detailLabel;
    
    UIButton *qyParm_knowButton = [[UIButton alloc] init];
    [qyParm_knowButton setTitle:@"我知道了" forState:UIControlStateNormal];
    [qyParm_knowButton setTitleColor:kWhiteColor forState:UIControlStateNormal];
    qyParm_knowButton.titleLabel.font = kGlobelRegularFont(14);
    [qyParm_knowButton addTarget:self action:@selector(qyFunc_know) forControlEvents:UIControlEventTouchUpInside];
    [contentView addSubview:qyParm_knowButton];
    self.qyParm_knowButton = qyParm_knowButton;
    
    [qyParm_knowButton mas_makeConstraints:^(MASConstraintMaker *make) {
        make.height.offset(kScaleWidth(40));
        make.centerX.offset(0);
        make.top.equalTo(detailLabel.mas_bottom).offset(kScaleWidth(10));
        make.width.offset(kScaleWidth(160));
    }];
    qyParm_knowButton.backgroundColor = kColor(0x75F78A);
    
    kCornerViewBorderRadius(qyParm_knowButton, kScaleWidth(20), 0, UIColor.clearColor);
    
    UIButton *qyParm_enterButton = [[UIButton alloc] init];
    [qyParm_enterButton setTitle:@"进入青少年模式 >" forState:UIControlStateNormal];
    [qyParm_enterButton setTitleColor:kColor(0x08D5B2) forState:UIControlStateNormal];
    qyParm_enterButton.titleLabel.font = kGlobelRegularFont(13);
    [qyParm_enterButton addTarget:self action:@selector(qyFunc_enter) forControlEvents:UIControlEventTouchUpInside];
    [contentView addSubview:qyParm_enterButton];
    self.qyParm_enterButton = qyParm_enterButton;
    
    [qyParm_enterButton mas_makeConstraints:^(MASConstraintMaker *make) {
        make.height.offset(kScaleWidth(30));
        make.centerX.offset(0);
        make.top.equalTo(qyParm_knowButton.mas_bottom).offset(kScaleWidth(6));
        make.width.offset(kScaleWidth(160));
    }];

    

}

- (void)qyFunc_enter {
   
    [self qyFunc_hideView];
    
    UIViewController *vc = [QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor];
    
    
    if ([[QYCLA_UserDefaults qyFunc_getUserModel].user_teenagers_flg isEqualToString:@"N"]) {




        QYCLA_OpenTeanagerModeController *open = [[QYCLA_OpenTeanagerModeController alloc] init];
        [vc.navigationController pushViewController:open animated:YES];
        
    } else {
        
        QYCLA_CloseTeanagerModeController *close = [[QYCLA_CloseTeanagerModeController alloc] init];
        [vc.navigationController pushViewController:close animated:YES];
        
    }
}

- (void)qyFunc_know {
    
    [self qyFunc_hideView];
    
}

- (void)qyFunc_showView {
    
    UIViewController* vc = [UIApplication sharedApplication].keyWindow.rootViewController;
    [vc.view addSubview:self];
    
    self.backgroundColor = [UIColor clearColor];
    self.containerView.bottom = 0;
    
    [UIView animateWithDuration:0.3 animations:^{
        
        self.backgroundColor = kRGBColor(0x000000, 0.5);
        self.containerView.top = (self.height - self.containerView.height) * 0.5;
        
    }];
    
}

- (void)qyFunc_hideView {
    
    kWeakObj(self);
    [UIView animateWithDuration:0.3 animations:^{
        kStrongObj(self);
       self.backgroundColor = [UIColor clearColor];
       self.containerView.top = self.height;
        if (self.qyParm_hideCallBack) {
            self.qyParm_hideCallBack();
        }
    } completion:^(BOOL finished) {
        [self removeFromSuperview];
    }];
    
}

- (void)layoutSubviews {
    [super layoutSubviews];
    
    
    CGFloat contentViewX = 0;
    CGFloat contentViewY = kScaleWidth(35);
    CGFloat contentViewW = self.containerView.width - contentViewX * 2;
    CGFloat contentViewH = self.containerView.height - contentViewY;
    self.contentView.frame = CGRectMake(contentViewX, contentViewY, contentViewW, contentViewH);
    [self.contentView qyFunc_cornerAllCornersWithCornerRadius:kScaleWidth(7.5)];
    
    CGFloat titleLabelX = 0;
    CGFloat titleLabelY = kScaleWidth(105);
    CGFloat titleLabelW = contentViewW - titleLabelX * 2;
    CGFloat titleLabelH = kScaleWidth(20);
    self.titleLabel.frame = CGRectMake(titleLabelX, titleLabelY, titleLabelW, titleLabelH);
    
    
    CGFloat detailLabelX = kScaleWidth(16);
    CGFloat detailLabelY = self.titleLabel.bottom + kScaleWidth(11);
    CGFloat detailLabelW = contentViewW - detailLabelX * 2;
    CGFloat detailLabelH = [self.detailLabel.text qyFunc_sizeWithFont:self.detailLabel.font maxW:detailLabelW].height;
    self.detailLabel.frame = CGRectMake(detailLabelX, detailLabelY, detailLabelW, detailLabelH);
    

    
    
  
    
}

@end
