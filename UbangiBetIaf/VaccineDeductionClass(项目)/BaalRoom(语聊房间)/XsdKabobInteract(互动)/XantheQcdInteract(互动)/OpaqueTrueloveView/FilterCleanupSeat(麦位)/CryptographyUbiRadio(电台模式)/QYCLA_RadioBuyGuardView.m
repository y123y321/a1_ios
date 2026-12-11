
#import "QYCLA_RadioBuyGuardView.h"
#import "QYCLA_CustomButton.h"
#import "QYCLA_RadioBuyGuardSuccessView.h"

@interface YZEGuardConfigModel : NSObject
@property (nonatomic, copy) NSString *radio_room_guard_silver_single_day;
@property (nonatomic, copy) NSString *radio_room_guard_bronze_single_day;
@property (nonatomic, copy) NSString *radio_room_guard_gold_price;
@property (nonatomic, copy) NSString *radio_room_guard_gold_single_day;
@property (nonatomic, copy) NSString *radio_room_guard_bronze_price;
@property (nonatomic, copy) NSString *radio_room_guard_silver_price;
@end

@implementation YZEGuardConfigModel


@end

@interface YZERadioBuyGuardModel : NSObject
@property (nonatomic, assign) YZEGuardType qyParm_guardType;
@property (nonatomic, copy) NSString *qyParm_headerIcon;
@property (nonatomic, copy) NSString *qyParm_typeIcon;
@property (nonatomic, copy) NSString *title;
@end

@implementation YZERadioBuyGuardModel


@end

@interface YZERadioBuyGuardTypeView : UIView
@property (nonatomic, weak) UIImageView *qyParm_typeImageView;
@end

@implementation YZERadioBuyGuardTypeView

- (instancetype)init {
    
    if (self = [super init]) {
        
        UIImageView *qyParm_typeImageView = [[UIImageView alloc] init];
        qyParm_typeImageView.contentMode = UIViewContentModeScaleAspectFit;
        [self addSubview:qyParm_typeImageView];
        self.qyParm_typeImageView = qyParm_typeImageView;
    }
    return self;
}

- (void)qyFunc_setViewDataWithIcon:(NSString *)icon {
    
    self.qyParm_typeImageView.image = [QYCLA_Image qyFunc_imageNamed:icon];
    
}


- (void)layoutSubviews {
    [super layoutSubviews];
    
    self.qyParm_typeImageView.frame = self.bounds;
    
}

@end


@interface QYCLA_RadioBuyGuardView ()<UIGestureRecognizerDelegate, UIScrollViewDelegate>

@property (nonatomic, weak) UIView *containerView;
@property (nonatomic, weak) UIImageView *headerImageView;
@property (nonatomic, weak) UIImageView *qyParm_avatarBorderView;
@property (nonatomic, weak) QYCLA_BUserImageView *qyParm_avatarImageView;
@property (nonatomic, weak) UILabel *titleLabel;
@property (nonatomic, weak) UIView *titleView;
@property (nonatomic, weak) UIScrollView *scrollView;
@property (nonatomic, weak) UIView *qyParm_indicatorView;
@property (nonatomic, weak) UIButton *qyParm_buyButton;
@property (nonatomic, strong) NSMutableArray *qyParm_buttonArray;
@property (nonatomic, strong) NSArray *qyParm_modelArray;
@property (nonatomic, strong) NSMutableArray *qyParm_listViewArray;
@property (nonatomic, strong) UIButton *selectedButton;
@property (nonatomic, weak) QYCLA_CustomButton *qyParm_buyGuardButton;
@property (nonatomic, strong) YZEGuardConfigModel *qyParm_configModel;
@property (nonatomic, strong) YZEVoiceRoomBaseRoomSeatModel *qyParm_hostModel;
@property (nonatomic, strong) NSString *room_id;

@end

@implementation QYCLA_RadioBuyGuardView

- (instancetype)initWithFrame:(CGRect)frame {
    
    if (self = [super initWithFrame:frame]) {
        
        [self qyFunc_setUpView];
        
        [self qyFunc_showView];
        
        [self qyFunc_addGesture];
        
        [self qyFunc_getData];
    }
    return self;
    
}

- (void)qyFunc_addGesture{
    
    kWeakObj(self);
    UITapGestureRecognizer *tap = [[UITapGestureRecognizer alloc] initWithActionBlock:^(id  _Nonnull sender) {
        kStrongObj(self);
        [self qyFunc_hideView];
    }];
    tap.delegate = self;
    [self addGestureRecognizer:tap];
}

- (BOOL)gestureRecognizer:(UIGestureRecognizer *)gestureRecognizer shouldReceiveTouch:(UITouch *)touch{
    
    if ([touch.view isDescendantOfView:self.containerView]) {
        
        return NO;
    }
    
    return YES;
}

- (void)qyFunc_setUpView {
    
    
    CGFloat containerViewW = self.width;
    CGFloat containerViewH = kScaleWidth(343) + kSafeAreaBottomHeight;
    CGFloat containerViewX = (self.width - containerViewW) * 0.5;
    CGFloat containerViewY = self.height;
    UIView *containerView = [[UIView alloc] init];
    containerView.backgroundColor = [UIColor clearColor];
    [self addSubview:containerView];
    self.containerView = containerView;
    self.containerView.frame = CGRectMake(containerViewX, containerViewY, containerViewW, containerViewH);
   
    CGFloat headerImageViewX = 0;
    CGFloat headerImageViewY = 0;
    CGFloat headerImageViewW = containerViewW - headerImageViewX * 2;
    CGFloat headerImageViewH = kScaleWidth(69);
    CGRect headerImageViewF = CGRectMake(headerImageViewX, headerImageViewY, headerImageViewW, headerImageViewH);
    UIImageView *headerImageView = [[UIImageView alloc] init];
    headerImageView.frame = headerImageViewF;
    [containerView addSubview:headerImageView];
    self.headerImageView = headerImageView;
    
    CGFloat avatarBorderViewW = kScaleWidth(56);
    CGFloat avatarBorderViewH = kScaleWidth(56);
    CGFloat avatarBorderViewX = kScaleWidth(17);
    CGFloat avatarBorderViewY =  headerImageViewY + (headerImageViewH - avatarBorderViewH) * 0.5;;
    CGRect avatarBorderViewF = CGRectMake(avatarBorderViewX, avatarBorderViewY, avatarBorderViewW, avatarBorderViewH);
    UIImageView *qyParm_avatarBorderView = [[UIImageView alloc] init];
    qyParm_avatarBorderView.backgroundColor = kRGBColor(0xffffff, 0.5);
    qyParm_avatarBorderView.frame = avatarBorderViewF;
    [containerView addSubview:qyParm_avatarBorderView];
    self.qyParm_avatarBorderView = qyParm_avatarBorderView;
    [qyParm_avatarBorderView qyFunc_cornerAllCornersWithCornerRadius:avatarBorderViewH * 0.5];
    
    CGFloat avatarImageViewW = kScaleWidth(50);
    CGFloat avatarImageViewH = kScaleWidth(50);
    CGFloat avatarImageViewX = avatarBorderViewX + (avatarBorderViewW - avatarImageViewW) * 0.5;
    CGFloat avatarImageViewY = avatarBorderViewY + (avatarBorderViewH - avatarImageViewH) * 0.5;
    CGRect avatarImageViewF = CGRectMake(avatarImageViewX, avatarImageViewY, avatarImageViewW, avatarImageViewH);
    QYCLA_BUserImageView *qyParm_avatarImageView = [[QYCLA_BUserImageView alloc] init];
    qyParm_avatarImageView.frame = avatarImageViewF;
    qyParm_avatarImageView.contentMode = UIViewContentModeScaleAspectFill;
    [containerView addSubview:qyParm_avatarImageView];
    self.qyParm_avatarImageView = qyParm_avatarImageView;
    [qyParm_avatarImageView qyFunc_cornerAllCornersWithCornerRadius:avatarImageViewH * 0.5];
    
    CGFloat titleViewW = containerViewW;
    CGFloat titleViewX = (self.containerView.width - titleViewW) * 0.5;
    CGFloat titleViewY = kScaleWidth(28);
    CGFloat titleViewH = kScaleWidth(30);
    CGRect titleViewF = CGRectMake(titleViewX, titleViewY, titleViewW, titleViewH);
    UIView *titleView = [[UIView alloc] init];
    titleView.frame = titleViewF;
    [containerView addSubview:titleView];
    self.titleView = titleView;
    
    
    CGFloat scrollViewX = 0;
    CGFloat scrollViewY = self.headerImageView.bottom;
    CGFloat scrollViewW = self.containerView.width - scrollViewX * 2;
    CGFloat scrollViewH = self.containerView.height - scrollViewY - kSafeAreaBottomHeight;
    CGRect scrollViewF = CGRectMake(scrollViewX, scrollViewY, scrollViewW, scrollViewH);
    UIScrollView *scrollView = [[UIScrollView alloc] init];
    scrollView.frame = scrollViewF;
    [scrollView qyFunc_contentInsetAdjustmentBehavior];
    scrollView.pagingEnabled = YES;
    scrollView.delegate = self;
    scrollView.bounces = NO;
    [containerView addSubview:scrollView];
    self.scrollView = scrollView;
    
    CGFloat titleLabelX = kScaleWidth(9);
    CGFloat titleLabelY = self.headerImageView.bottom + kScaleWidth(8);
    CGFloat titleLabelW = containerViewW - titleLabelX * 2;
    CGFloat titleLabelH = kScaleWidth(14);
    CGRect titleLabelF = CGRectMake(titleLabelX, titleLabelY, titleLabelW, titleLabelH);
    UILabel *titleLabel = [[UILabel alloc] init];
    titleLabel.frame = titleLabelF;
    titleLabel.font = kGlobelRegularFont(12);
    titleLabel.textColor = kTitleColor666;
    [containerView addSubview:titleLabel];
    self.titleLabel = titleLabel;
    
    CGFloat buyGuardButtonW = kScaleWidth(270);
    CGFloat buyGuardButtonH = kScaleWidth(40);
    CGFloat buyGuardButtonX = (containerViewW - buyGuardButtonW) * 0.5;
    CGFloat buyGuardButtonY = containerViewH - buyGuardButtonH - kScaleWidth(20)- kSafeAreaBottomHeight;
    CGRect buyGuardButtonF = CGRectMake(buyGuardButtonX, buyGuardButtonY, buyGuardButtonW, buyGuardButtonH);
    QYCLA_CustomButton *qyParm_buyGuardButton = [[QYCLA_CustomButton alloc] init];
    qyParm_buyGuardButton.qyParm_customType = YZECustomTypeTitleRightImageLeftCenter;
    qyParm_buyGuardButton.frame = buyGuardButtonF;
    qyParm_buyGuardButton.margin = kScaleWidth(9);
    [qyParm_buyGuardButton setImage:kLitCoinImage forState:UIControlStateNormal];

    [qyParm_buyGuardButton setTitleColor:kColor(0xFEFEFE) forState:UIControlStateNormal];
    qyParm_buyGuardButton.titleLabel.font = kGlobelMediumFont(14);
    qyParm_buyGuardButton.backgroundColor = kThemeColor;
    [qyParm_buyGuardButton addTarget:self action:@selector(buttonClick) forControlEvents:UIControlEventTouchUpInside];
    [containerView addSubview:qyParm_buyGuardButton];
    self.qyParm_buyGuardButton = qyParm_buyGuardButton;
    [self.qyParm_buyGuardButton qyFunc_cornerAllCornersWithCornerRadius:buyGuardButtonH * 0.5];
    
    NSUInteger count = self.qyParm_modelArray.count;
    
    scrollView.contentSize = CGSizeMake(self.containerView.width * count, 0);
    
    
    for (NSInteger i = 0; i < self.qyParm_modelArray.count; i++) {
        
        YZERadioBuyGuardModel *categoryModel = self.qyParm_modelArray[i];
        
        CGFloat listViewW = scrollViewW;
        CGFloat listViewX = i * scrollViewW;
        CGFloat listViewY = 0;
        CGFloat listViewH = scrollViewH - listViewY * 2;
        CGRect listViewF = CGRectMake(listViewX, listViewY, listViewW, listViewH);
        
        YZERadioBuyGuardTypeView *qyParm_listView = [[YZERadioBuyGuardTypeView alloc] init];
        qyParm_listView.frame = listViewF;
        [self.scrollView addSubview:qyParm_listView];
        
        [qyParm_listView qyFunc_setViewDataWithIcon:categoryModel.qyParm_typeIcon];
     
        [self.qyParm_listViewArray addObject:qyParm_listView];
        
    }
    
     
    
    [self qyFunc_setQyParm_segment];
    
}

- (void)qyFunc_getData {
    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("room/radio/guardConfig") pamameters:@{} qySucHandler:^(id  _Nonnull responseObject) {

        
        NSDictionary *d = [responseObject valueForKey:@"d"];
        YZEGuardConfigModel *qyParm_configModel = [YZEGuardConfigModel qyFunc_modelWithJson:d];
        self.qyParm_configModel = qyParm_configModel;
        
        [self qyFunc_dSetbuyButton];
        
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    }];
    
}


- (void)qyFunc_dSetbuyButton {
    
    if (self.selectedButton.tag == YZEGuardBronze) {
        [self.qyParm_buyGuardButton setTitle:[NSString stringWithFormat:@"%@（%@天）立即开通", self.qyParm_configModel.radio_room_guard_bronze_price, self.qyParm_configModel.radio_room_guard_bronze_single_day] forState:UIControlStateNormal];
    } else if (self.selectedButton.tag == YZEGuardSilver) {
        [self.qyParm_buyGuardButton setTitle:[NSString stringWithFormat:@"%@（%@天）立即开通", self.qyParm_configModel.radio_room_guard_silver_price, self.qyParm_configModel.radio_room_guard_silver_single_day] forState:UIControlStateNormal];
    } else if (self.selectedButton.tag == YZEGuardGold) {
          [self.qyParm_buyGuardButton setTitle:[NSString stringWithFormat:@"%@（%@天）立即开通", self.qyParm_configModel.radio_room_guard_gold_price, self.qyParm_configModel.radio_room_guard_gold_single_day] forState:UIControlStateNormal];
    }
    
}

- (void)qyFunc_setQyParm_segment {
    
    NSUInteger count = self.qyParm_modelArray.count;
    
    for (NSUInteger i = 0; i < count; i++) {
        
        YZERadioBuyGuardModel *categoryModel = self.qyParm_modelArray[i];

        UIButton *titleButton = [UIButton buttonWithType:UIButtonTypeCustom];
        [titleButton setTitleColor:kColor(0xffffff) forState:UIControlStateSelected];
        [titleButton setTitleColor:kColor(0xffffff) forState:UIControlStateNormal];
        titleButton.selected = NO;
        titleButton.tag = categoryModel.qyParm_guardType;
        titleButton.titleLabel.font = kGlobelRegularFont(12);
        [titleButton addTarget:self action:@selector(titleClick:) forControlEvents:UIControlEventTouchUpInside];
        [self.titleView addSubview:titleButton];
        [titleButton setTitle:categoryModel.title forState:UIControlStateNormal];
        
        CGFloat titleButtonW = kScaleWidth(80);
        CGFloat titleButtonX = self.titleView.width - titleButtonW *count    - kScaleWidth(8) + titleButtonW * i;
        CGFloat titleButtonY = 0;
        CGFloat titleButtonH = self.titleView.height - titleButtonY * 2;
        titleButton.frame = CGRectMake(titleButtonX, titleButtonY, titleButtonW, titleButtonH);
        
        [self.qyParm_buttonArray addObject:titleButton];
    }
    
    UIButton *firstTitleButton = self.qyParm_buttonArray.lastObject;
    kLog(@"---firstTitleButton=%@", firstTitleButton.titleLabel.text);
    UIView *qyParm_indicatorView = [[UIView alloc] init];
    qyParm_indicatorView.backgroundColor = kColor(0xffffff);
    qyParm_indicatorView.height = kScaleWidth(3);
    qyParm_indicatorView.top = self.titleView.height - qyParm_indicatorView.height -  kScaleWidth(1);
    qyParm_indicatorView.width = kScaleWidth(11);
    qyParm_indicatorView.centerX = firstTitleButton.centerX;
    qyParm_indicatorView.layer.cornerRadius = kScaleWidth(1.5);
    [self.titleView addSubview:qyParm_indicatorView];
    self.qyParm_indicatorView = qyParm_indicatorView;
    
    [self titleClick:firstTitleButton];
    
}

- (void)titleClick:(UIButton *)sender {
    
    kLog(@"---selectedButton=%@---sender=%@", self.selectedButton.titleLabel.text, sender.titleLabel.text)
    
    if (sender == self.selectedButton) {
        
        return;
    }
    self.selectedButton.selected = NO;
    self.selectedButton.titleLabel.font = kGlobelRegularFont(12);
    sender.selected = YES;
    sender.titleLabel.font = kGlobelMediumFont(16);
    self.selectedButton = sender;
    
    
    [UIView animateWithDuration:0.25 animations:^{
        self.qyParm_indicatorView.centerX = sender.centerX;
    }];
    
    CGPoint offset = self.scrollView.contentOffset;
   
    if (sender.tag == YZEGuardGold) {
        offset.x = 0;
    } else if (sender.tag == YZEGuardSilver) {
        offset.x = self.scrollView.width;
    } else if (sender.tag == YZEGuardBronze) {
        offset.x = self.scrollView.width * 2;
    }
    [self.scrollView setContentOffset:offset animated:YES];
    
    [self qyFunc_dSetbuyButton];
    
    for (YZERadioBuyGuardModel *categoryModel in self.qyParm_modelArray) {
        
        if (categoryModel.qyParm_guardType == sender.tag) {
            self.headerImageView.image = [QYCLA_Image qyFunc_imageNamed:categoryModel.qyParm_headerIcon];
            return;
        }
        
    }
}

- (void)hn_addChildVcView {
}


- (void)scrollViewDidEndScrollingAnimation:(UIScrollView *)scrollView
{
    
    [self hn_addChildVcView];
}





- (void)scrollViewDidEndDecelerating:(UIScrollView *)scrollView
{
    
    NSUInteger index = scrollView.contentOffset.x / scrollView.width;
    UIButton *titleButton = self.qyParm_buttonArray[index];
    [self titleClick:titleButton];
    
    [self hn_addChildVcView];
}


- (void)qyFunc_selectDeFaultGuardType:(YZEGuardType)qyParm_guardType {
 
    for (UIButton *qyParm_selectButton in self.qyParm_buttonArray) {
        
        if (qyParm_selectButton.tag == qyParm_guardType) {
            kLog(@"---%@", qyParm_selectButton.titleLabel.text);
            [self titleClick:qyParm_selectButton];
            return;
        }
    }
   
}

- (void)qyFunc_setHostDataWithModel:(YZEVoiceRoomBaseRoomSeatModel *)qyParm_hostModel room_id:(nonnull NSString *)room_id{
    self.qyParm_hostModel = qyParm_hostModel;
    self.room_id = room_id;
    
    [self.qyParm_avatarImageView qyFunc_setImageWithUrl:qyParm_hostModel.user_avatar];

    self.titleLabel.text = [NSString stringWithFormat:@"在当前房间守护 %@", qyParm_hostModel.user_nickname];
    
    self.titleLabel.attributedText = [NSMutableAttributedString qyFunc_setAttributesWithDictionry:@{NSForegroundColorAttributeName : kTitleColor999} text:self.titleLabel.text rangString:@"在当前房间守护"];
}


- (void)buttonClick {
    
    
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    parameters[@"room_id"] = self.room_id;



    parameters[kHMD("guard_user_id")] = self.qyParm_hostModel.user_id;

    
    if (self.selectedButton.tag == YZEGuardBronze) {
        parameters[kHMD("guard_category")] = kHMD("bronze");

    } else if (self.selectedButton.tag == YZEGuardSilver) {
        parameters[kHMD("guard_category")] = kHMD("silver");

    } else if (self.selectedButton.tag == YZEGuardGold) {
        parameters[kHMD("guard_category")] = kHMD("gold");

    }
    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("room/radio/buyRadioGuard") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

        [self qyFunc_hideView];
        
        UIViewController *vc = [QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor];
        
        QYCLA_RadioBuyGuardSuccessView *success = [[QYCLA_RadioBuyGuardSuccessView alloc] initWithFrame:vc.view.bounds];
        
        [success qyFunc_guardSuccessWithGuardType:self.selectedButton.tag];
        
        [vc.view addSubview:success];
        
        
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    }];
    
    
}


- (void)qyFunc_showView {
    
    self.backgroundColor = [UIColor clearColor];
    self.containerView.top = self.height;
    [UIView animateWithDuration:0.3 animations:^{
        
        self.containerView.bottom = self.height;
        self.backgroundColor = kRGBColor(0x000000, 0.2);
    }];
    
}

- (void)qyFunc_hideView {
    
    
    [UIView animateWithDuration:0.3 animations:^{
        
        self.containerView.top = self.height;
        self.backgroundColor = [UIColor clearColor];
        
    } completion:^(BOOL finished) {
        [self removeFromSuperview];
    }];
    
}

- (NSArray *)qyParm_modelArray {
    
    if (!_qyParm_modelArray) {
        
        YZERadioBuyGuardModel *gold = [[YZERadioBuyGuardModel alloc] init];
        gold.qyParm_headerIcon = kHMD("guard_buy_header_gold");

        gold.qyParm_typeIcon = kHMD("guard_type_whole_gold");

        gold.title = @"黄金守护";
        gold.qyParm_guardType = YZEGuardGold;
        
        YZERadioBuyGuardModel *silver = [[YZERadioBuyGuardModel alloc] init];
        silver.qyParm_headerIcon = kHMD("guard_buy_header_silver");

        silver.qyParm_typeIcon = kHMD("guard_type_whole_silver");

        silver.title = @"白银守护";
        silver.qyParm_guardType = YZEGuardSilver;
        
        YZERadioBuyGuardModel *bronze = [[YZERadioBuyGuardModel alloc] init];
        bronze.qyParm_headerIcon = kHMD("guard_buy_header_bronze");

        bronze.qyParm_typeIcon = kHMD("guard_type_whole_bronze");

        bronze.title = @"青铜守护";
        bronze.qyParm_guardType = YZEGuardBronze;
    
        return @[gold,silver, bronze];
    }
    return _qyParm_modelArray;
}

- (NSMutableArray *)qyParm_listViewArray {
    
    if (!_qyParm_listViewArray) {
        _qyParm_listViewArray = [NSMutableArray array];
    }
    return _qyParm_listViewArray;
}

- (NSMutableArray *)qyParm_buttonArray {
    
    
    if (!_qyParm_buttonArray) {
        _qyParm_buttonArray = [NSMutableArray array];
    }
    return _qyParm_buttonArray;
}

@end
