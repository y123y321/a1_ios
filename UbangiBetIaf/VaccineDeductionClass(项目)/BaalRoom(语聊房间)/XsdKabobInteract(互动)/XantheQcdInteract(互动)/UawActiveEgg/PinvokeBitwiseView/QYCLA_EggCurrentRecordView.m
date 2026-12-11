
#import "QYCLA_EggCurrentRecordView.h"
#import "QYCLA_BaseGiftDetailModel.h"
#import "UIImageView+Extension.h"
@interface YZEEggCurrentRecordCell : UITableViewCell

@property (nonatomic, weak) UIImageView *qyParm_giftImageView;
@property (nonatomic, weak) UILabel *qyParm_giftLabel;
@property (nonatomic, weak) UILabel *qyParm_worthLabel;
@property (nonatomic, weak) UIImageView *qyParm_coinImageView;

@end

@implementation YZEEggCurrentRecordCell

static NSString *const reuseId = @"YZEEggCurrentRecordCell";
+ (instancetype)qyFunc_cellWithTableView:(UITableView *)tableView {
    
    YZEEggCurrentRecordCell *cell = [tableView dequeueReusableCellWithIdentifier:reuseId];
    
    if (!cell) {
        cell = [[YZEEggCurrentRecordCell alloc] initWithStyle:UITableViewCellStyleValue1 reuseIdentifier:reuseId];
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
    
    
    UIImageView *qyParm_giftImageView = [[UIImageView alloc] init];
    [self.contentView addSubview:qyParm_giftImageView];
    self.qyParm_giftImageView = qyParm_giftImageView;
    
    UILabel *qyParm_giftLabel = [[UILabel alloc] init];
    qyParm_giftLabel.textColor = kTitleColor222;
    qyParm_giftLabel.font = kGlobelRegularFont(12);
    [self.contentView addSubview:qyParm_giftLabel];
    self.qyParm_giftLabel = qyParm_giftLabel;
    
    UILabel *qyParm_worthLabel = [[UILabel alloc] init];
    qyParm_worthLabel.textColor = kYellowColor2;
    qyParm_worthLabel.font = kGlobelRegularFont(12);
    qyParm_worthLabel.textAlignment = NSTextAlignmentRight;
    [self.contentView addSubview:qyParm_worthLabel];
    self.qyParm_worthLabel = qyParm_worthLabel;

    UIImageView *qyParm_coinImageView = [[UIImageView alloc] init];
    qyParm_coinImageView.image = [QYCLA_Image qyFunc_imageNamed:kHMD("coin_icon")];


    [self.contentView addSubview:qyParm_coinImageView];
    self.qyParm_coinImageView = qyParm_coinImageView;
    
}

- (void)qyFunc_setCellDataWithModel:(QYCLA_BaseGiftDetailModel *)model {
    
    [self.qyParm_giftImageView showImageWithGift_id:model.gift_id qyParm_gift_name:model.gift_name qyParm_gift_logo:model.gift_logo];
    
    
    self.qyParm_giftLabel.text = [NSString stringWithFormat:@"%@ x%@", model.gift_name, model.gift_number];
    
    self.qyParm_worthLabel.text = [NSString stringWithFormat:@"%@", model.gift_coin];
    
    
}

- (void)layoutSubviews {
    [super layoutSubviews];
    
    CGFloat giftImageViewW = kScaleWidth(36);
    CGFloat giftImageViewH = kScaleWidth(36);
    CGFloat giftImageViewX = kScaleWidth(17);
    CGFloat giftImageViewY = (self.height - giftImageViewH) * 0.5;
    self.qyParm_giftImageView.frame = CGRectMake(giftImageViewX, giftImageViewY, giftImageViewW, giftImageViewH);
    
    
    CGFloat giftLabelX = self.qyParm_giftImageView.right + kScaleWidth(10);
    CGFloat giftLabelY = 0;
    CGFloat giftLabelW = kScaleWidth(150);
    CGFloat giftLabelH = self.height - giftLabelY * 0.5;
    self.qyParm_giftLabel.frame = CGRectMake(giftLabelX, giftLabelY, giftLabelW, giftLabelH);
    
    
    CGFloat coinImageViewW = kScaleWidth(15);
    CGFloat coinImageViewH = kScaleWidth(15);
    CGFloat coinImageViewX = self.width - giftImageViewX - coinImageViewW;
    CGFloat coinImageViewY = (self.height - coinImageViewH) * 0.5;
    self.qyParm_coinImageView.frame = CGRectMake(coinImageViewX, coinImageViewY, coinImageViewW, coinImageViewH);
    
    CGFloat worthLabelW = kScaleWidth(100);
    CGFloat worthLabelX = self.qyParm_coinImageView.left - kScaleWidth(10) - worthLabelW;
    CGFloat worthLabelY = 0;
    CGFloat worthLabelH = self.height - worthLabelY * 2;
    self.qyParm_worthLabel.frame = CGRectMake(worthLabelX, worthLabelY, worthLabelW, worthLabelH);
    
}

@end


@interface QYCLA_EggCurrentRecordView ()<UITableViewDataSource, UITableViewDelegate, UIGestureRecognizerDelegate>
@property (nonatomic, weak) UIView *containerView;
@property (nonatomic, weak) UILabel *titleLabel;
@property (nonatomic, weak) UIButton *qyParm_closeButton;
@property (nonatomic, weak) UITableView *tableView;
@property (nonatomic, strong) NSMutableArray *dataSourceArray;

@end

@implementation QYCLA_EggCurrentRecordView

- (instancetype)initWithFrame:(CGRect)frame {
    
    if (self = [super initWithFrame:frame]) {
        
        [self qyFunc_setUpView];
        
        [self qyFunc_addGesture];
        
        [self qyFunc_showView];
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
    
    CGFloat containerViewW = kScaleWidth(375);
    CGFloat containerViewH = kScaleWidth(398) + kSafeAreaBottomHeight;
    CGFloat containerViewX = (self.width - containerViewW) * 0.5;
    CGFloat containerViewY = self.height;
    UIView *containerView = [[UIView alloc] init];
    containerView.backgroundColor = kRGBColor(0xffffff, 1.0);
    [self addSubview:containerView];
    self.containerView = containerView;
    self.containerView.frame = CGRectMake(containerViewX, containerViewY, containerViewW, containerViewH);
    [self.containerView qyFunc_cornerByRoundingCorners:UIRectCornerTopLeft | UIRectCornerTopRight cornerRadius:kScaleWidth(8)];
    
    UILabel *titleLabel = [[UILabel alloc] init];
    titleLabel.textColor = kTitleColor222;
    titleLabel.font = kGlobelRegularFont(17);
    titleLabel.textAlignment = NSTextAlignmentCenter;
    titleLabel.text = @"本次中奖记录";
    [containerView addSubview:titleLabel];
    self.titleLabel = titleLabel;
    
    UIButton *qyParm_closeButton = [[UIButton alloc] init];
    [qyParm_closeButton setImage:[QYCLA_Image qyFunc_imageNamed:kHMD("room_close_button")] forState:UIControlStateNormal];

    [qyParm_closeButton addTarget:self action:@selector(qyFunc_hideView) forControlEvents:UIControlEventTouchUpInside];
    [containerView addSubview:qyParm_closeButton];
    self.qyParm_closeButton = qyParm_closeButton;
    
    
    UITableView *tableView = [[UITableView alloc] init];
    tableView.dataSource = self;
    tableView.rowHeight = kScaleWidth(56);
    tableView.separatorColor = kLineAlphaColor(0.8);
    [tableView qyFunc_contentInsetAdjustmentBehavior];
    tableView.separatorInset = UIEdgeInsetsMake(0, kScaleWidth(56), 0, 0);
    [containerView addSubview:tableView];
    self.tableView = tableView;
    tableView.tableFooterView = [UIView new];
    
}

- (void)qyFunc_setViewDataWithArray:(NSArray<QYCLA_BaseGiftDetailModel *> *)array {
    
    [self.dataSourceArray removeAllObjects];
    
    [self.dataSourceArray addObjectsFromArray:array];
    
    [self.tableView reloadData];

}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return self.dataSourceArray.count;
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    
    YZEEggCurrentRecordCell *cell = [YZEEggCurrentRecordCell qyFunc_cellWithTableView:tableView];
    
    [cell qyFunc_setCellDataWithModel:self.dataSourceArray[indexPath.row]];
    
    return cell;
}

- (void)qyFunc_showView {
   
    self.backgroundColor = [UIColor clearColor];
    self.containerView.top = self.height;
    [UIView animateWithDuration:0.3 animations:^{
        self.containerView.bottom = self.height;
        self.backgroundColor = kRGBColor(0x000000, 0.2);
    } completion:^(BOOL finished) {
        
    
    }];
}

- (void)qyFunc_hideView {
    
    [UIView animateWithDuration:0.3 animations:^{
        self.backgroundColor = [UIColor clearColor];
        self.containerView.top = self.height;
    } completion:^(BOOL finished) {
        [self removeFromSuperview];
    }];
    
 
}

- (NSMutableArray *)dataSourceArray {
    
    if (!_dataSourceArray) {
        _dataSourceArray = [NSMutableArray array];
    }
    return _dataSourceArray;
}


- (void)layoutSubviews {
    [super layoutSubviews];
    
    
    CGFloat titleLabelX = 0;
    CGFloat titleLabelY = kScaleWidth(19);
    CGFloat titleLabelW = self.containerView.width - titleLabelX * 2;
    CGFloat titleLabelH = kScaleWidth(29);
    self.titleLabel.frame = CGRectMake(titleLabelX, titleLabelY, titleLabelW, titleLabelH);
    
    CGFloat closeButtonW = kScaleWidth(33);
    CGFloat closeButtonH = kScaleWidth(33);
    CGFloat closeButtonX = self.containerView.width - kScaleWidth(15) - closeButtonW;
    CGFloat closeButtonY = kScaleWidth(5);
    self.qyParm_closeButton.frame = CGRectMake(closeButtonX, closeButtonY, closeButtonW, closeButtonH);
    
    
    CGFloat tableViewX = 0;
    CGFloat tableViewY = self.titleLabel.bottom;
    CGFloat tableViewW = self.containerView.width - tableViewX * 2;
    CGFloat tableViewH = self.containerView.height - tableViewY - kSafeAreaBottomHeight;
    self.tableView.frame = CGRectMake(tableViewX, tableViewY, tableViewW, tableViewH);
    
}

@end
