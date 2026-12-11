
#define ITEM_HEIGHT      kScaleWidth(25)
#define ITEM_LINE_SPACE  kScaleWidth(14)
#define COLUMN_COUNT      2


#import "QYCLA_EggTotalRecordView.h"
#import "QYCLA_BaseGiftDetailModel.h"
#import "UIImageView+Extension.h"
@interface YZEEggTotalRecordModel : NSObject

@property (nonatomic, copy) NSString *number;
@property (nonatomic, copy) NSString *create_time;
@property (nonatomic, strong) NSArray <QYCLA_BaseGiftDetailModel *>* gift_list;
@end

@implementation YZEEggTotalRecordModel

+ (NSDictionary *)modelContainerPropertyGenericClass {
    return @{kHMD("gift_list") : [QYCLA_BaseGiftDetailModel class]};

}

@end

@interface YZEEggTotalRecordLayout : NSObject

@property (nonatomic, assign, readonly) CGRect qyParm_containerF;
@property (nonatomic, assign, readonly) CGRect qyParm_titleF;
@property (nonatomic, assign, readonly) CGRect qyParm_timeF;
@property (nonatomic, assign, readonly) CGRect qyParm_giftF;
@property (nonatomic, assign, readonly) CGFloat cellHeight;
@property (nonatomic, strong) YZEEggTotalRecordModel *model;
@end


@implementation YZEEggTotalRecordLayout

- (void)qyFunc_layoutWithModel:(YZEEggTotalRecordModel *)model {
    self.model = model;
    
    
    CGFloat containerX = kScaleWidth(10);
    CGFloat containerW = kWidth - containerX * 2;
    CGFloat containerY = 0;
    
    
    CGFloat titleX = kScaleWidth(17);
    CGFloat titleY = kScaleWidth(15);
    CGFloat titleW = kScaleWidth(150);
    CGFloat qyParm_titleH = kScaleWidth(13);
    _qyParm_titleF = CGRectMake(titleX, titleY, titleW, qyParm_titleH);
    
    
    CGFloat timeW = kScaleWidth(150);
    CGFloat timeX = containerW - timeW - titleX;
    CGFloat timeY = kScaleWidth(15);
    CGFloat timeH = kScaleWidth(13);
    _qyParm_timeF = CGRectMake(timeX, timeY, timeW, timeH);
    
    NSInteger line = (model.gift_list.count + COLUMN_COUNT - 1) / COLUMN_COUNT;
    
    CGFloat giftX = kScaleWidth(5);
    CGFloat giftY = kScaleWidth(40);
    CGFloat giftW = containerW - giftX * 2;
    CGFloat giftH = line * (ITEM_HEIGHT + ITEM_LINE_SPACE) - ITEM_LINE_SPACE;
    _qyParm_giftF = CGRectMake(giftX, giftY, giftW, giftH);
    
    
    CGFloat containerH = CGRectGetMaxY(_qyParm_giftF) + kScaleWidth(15);
    _qyParm_containerF = CGRectMake(containerX, containerY, containerW, containerH);
    
    _cellHeight = CGRectGetMaxY(_qyParm_containerF) + kScaleWidth(3);


}

@end


@interface YZEEggTotalRecordGiftCell : UICollectionViewCell

@property (nonatomic, weak) UIImageView *qyParm_giftImageView;
@property (nonatomic, weak) UILabel *qyParm_giftLabel;

@end

@implementation YZEEggTotalRecordGiftCell

- (instancetype)initWithFrame:(CGRect)frame {
    
    if (self = [super initWithFrame:frame]) {
        [self qyFunc_setUpCell];
    }
    return self;
}

- (void)qyFunc_setUpCell {
    
    UIImageView *qyParm_giftImageView = [[UIImageView alloc] init];
    [self.contentView addSubview:qyParm_giftImageView];
    self.qyParm_giftImageView = qyParm_giftImageView;
    
    UILabel *qyParm_giftLabel = [[UILabel alloc] init];
    qyParm_giftLabel.textColor = kTitleColor666;
    qyParm_giftLabel.font = kGlobelRegularFont(12);
    [self.contentView addSubview:qyParm_giftLabel];
    self.qyParm_giftLabel = qyParm_giftLabel;
}

- (void)qyFunc_setCellDataWithModel:(QYCLA_BaseGiftDetailModel *)model {
    
    [self.qyParm_giftImageView showImageWithGift_id:model.gift_id qyParm_gift_name:model.gift_name qyParm_gift_logo:model.gift_logo];
    
    self.qyParm_giftLabel.text = [NSString stringWithFormat:@"%@ x%@", model.gift_name, model.gift_number];
    
}

- (void)layoutSubviews {
    [super layoutSubviews];
    
    CGFloat giftImageViewW = kScaleWidth(25);
    CGFloat giftImageViewH = kScaleWidth(25);
    CGFloat giftImageViewX = kScaleWidth(26);
    CGFloat giftImageViewY = (self.height - giftImageViewH) * 0.5;
    self.qyParm_giftImageView.frame = CGRectMake(giftImageViewX, giftImageViewY, giftImageViewW, giftImageViewH);
    
    CGFloat giftLabelX = self.qyParm_giftImageView.right + kScaleWidth(7);
    CGFloat giftLabelY = 0;
    CGFloat giftLabelW = self.width - giftLabelX;
    CGFloat giftLabelH = self.height - giftLabelY * 2;
    self.qyParm_giftLabel.frame = CGRectMake(giftLabelX, giftLabelY, giftLabelW, giftLabelH);
    
}

@end

@interface YZEEggTotalRecordCell : UITableViewCell<UICollectionViewDataSource>


@property (nonatomic, weak) UIImageView *containerView;
@property (nonatomic, weak) UILabel *titleLabel;
@property (nonatomic, weak) UILabel *qyParm_timeLabel;
@property (nonatomic, weak) UICollectionView *collectionView;
@property (nonatomic, strong) NSMutableArray *dataSourceArray;
@property (nonatomic, strong) YZEEggTotalRecordLayout *layout;

@end

@implementation YZEEggTotalRecordCell

static NSString *const reuseId = @"YZEEggTotalRecordCell";
static NSString *const gift_reuseId = @"YZEEggTotalRecordGiftCell";
+ (instancetype)qyFunc_cellWithTableView:(UITableView *)tableView {
    
    YZEEggTotalRecordCell *cell = [tableView dequeueReusableCellWithIdentifier:reuseId];
    
    if (!cell) {
        cell = [[YZEEggTotalRecordCell alloc] initWithStyle:UITableViewCellStyleValue1 reuseIdentifier:reuseId];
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

    
    UIImage *image = [QYCLA_Image qyFunc_imageNamed:kHMD("egg_total_record_container")];

    
    CGFloat top = image.size.height * 0.5;
    CGFloat left = image.size.width * 0.5;
    CGFloat bottom = image.size.height * 0.5;
    CGFloat right = image.size.width * 0.5;
    
    UIImage *newImage = [image resizableImageWithCapInsets:UIEdgeInsetsMake(top, left, bottom, right)];
    
    UIImageView *containerView = [[UIImageView alloc] init];
    containerView.image = newImage;
    containerView.backgroundColor = kColor(0xffffff);
    [self.contentView addSubview:containerView];
    self.containerView = containerView;
    
    
    UILabel *titleLabel = [[UILabel alloc] init];
    titleLabel.textColor = kTitleColor222;
    titleLabel.font = kGlobelRegularFont(12);
    [containerView addSubview:titleLabel];
    self.titleLabel = titleLabel;
    
    UILabel *qyParm_timeLabel = [[UILabel alloc] init];
    qyParm_timeLabel.textAlignment = NSTextAlignmentRight;
    qyParm_timeLabel.textColor = kTitleColor999;
    qyParm_timeLabel.font = kGlobelRegularFont(12);
    [containerView addSubview:qyParm_timeLabel];
    self.qyParm_timeLabel = qyParm_timeLabel;
    
    
    UICollectionViewFlowLayout *layout = [[UICollectionViewFlowLayout alloc] init];
    layout.itemSize = CGSizeMake(kScaleWidth(170), ITEM_HEIGHT);
    layout.minimumLineSpacing = ITEM_LINE_SPACE;
    layout.minimumInteritemSpacing = kScaleWidth(0);
    layout.scrollDirection = UICollectionViewScrollDirectionVertical;
    
    UICollectionView *collectionView = [[UICollectionView alloc] initWithFrame:CGRectZero collectionViewLayout:layout];
    collectionView.dataSource = self;
    collectionView.backgroundColor = kColor(0xffffff);
    [collectionView qyFunc_contentInsetAdjustmentBehavior];
    [collectionView registerClass:[YZEEggTotalRecordGiftCell class] forCellWithReuseIdentifier:gift_reuseId];
    [containerView addSubview:collectionView];
    self.collectionView = collectionView;
    
}


- (void)qyFunc_setCellDataWithLayout:(YZEEggTotalRecordLayout *)layout {
    self.layout = layout;
    
    [self.dataSourceArray removeAllObjects];
    
    YZEEggTotalRecordModel *model = layout.model;
    
    [self.dataSourceArray addObjectsFromArray:model.gift_list];
    
    self.titleLabel.text = [NSString stringWithFormat:@"连砸%@次抽中", model.number];
    
    self.qyParm_timeLabel.text = [model.create_time qyFunc_returnChatDateFromTimeStamp];
    
    [self.collectionView reloadData];
    
    [self setNeedsLayout];
    [self layoutIfNeeded];
    
}

- (NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section {
    return self.dataSourceArray.count;
}

- (UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath {
    
    YZEEggTotalRecordGiftCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:gift_reuseId forIndexPath:indexPath];
    
    [cell qyFunc_setCellDataWithModel:self.dataSourceArray[indexPath.item]];
    
    return cell;
}

- (NSMutableArray *)dataSourceArray {
    
    if (!_dataSourceArray) {
        _dataSourceArray = [NSMutableArray array];
    }
    return _dataSourceArray;
}
- (void)layoutSubviews {
    [super layoutSubviews];
    
 
    
    self.containerView.frame = self.layout.qyParm_containerF;
    [self.containerView qyFunc_cornerAllCornersWithCornerRadius:kScaleWidth(4)];

    self.titleLabel.frame = self.layout.qyParm_titleF;

    self.qyParm_timeLabel.frame = self.layout.qyParm_timeF;

    self.collectionView.frame = self.layout.qyParm_giftF;
    
}

@end


@interface QYCLA_EggTotalRecordView ()<UITableViewDataSource, UITableViewDelegate, UIGestureRecognizerDelegate>
@property (nonatomic, weak) UIView *containerView;
@property (nonatomic, weak) UILabel *titleLabel;
@property (nonatomic, weak) UILabel *qyParm_detaileLabel;
@property (nonatomic, weak) UIButton *qyParm_closeButton;
@property (nonatomic, weak) UITableView *tableView;
@property (nonatomic, strong) NSMutableArray *dataSourceArray;

@end

@implementation QYCLA_EggTotalRecordView

- (instancetype)initWithFrame:(CGRect)frame {
    
    if (self = [super initWithFrame:frame]) {
        [self qyFunc_setUpView];
        
        [self qyFunc_showView];
        
        [self qyFunc_addGesture];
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
    titleLabel.font = kGlobelRegularFont(16);
    titleLabel.textAlignment = NSTextAlignmentCenter;
    titleLabel.text = @"我的中奖记录";
    [containerView addSubview:titleLabel];
    self.titleLabel = titleLabel;

    UILabel *qyParm_detaileLabel = [[UILabel alloc] init];
    qyParm_detaileLabel.textColor = kTitleColor999;
    qyParm_detaileLabel.font = kGlobelRegularFont(11);
    qyParm_detaileLabel.textAlignment = NSTextAlignmentCenter;
    qyParm_detaileLabel.text = @"最近100条中奖记录";
    [containerView addSubview:qyParm_detaileLabel];
    self.qyParm_detaileLabel = qyParm_detaileLabel;

    
    UIButton *qyParm_closeButton = [[UIButton alloc] init];
    [qyParm_closeButton setImage:[QYCLA_Image qyFunc_imageNamed:kHMD("room_close_button")] forState:UIControlStateNormal];

    [qyParm_closeButton addTarget:self action:@selector(qyFunc_hideView) forControlEvents:UIControlEventTouchUpInside];
    [containerView addSubview:qyParm_closeButton];
    self.qyParm_closeButton = qyParm_closeButton;
    
    
    UITableView *tableView = [[UITableView alloc] init];
    tableView.dataSource = self;
    tableView.delegate = self;
    tableView.separatorStyle = UITableViewCellSeparatorStyleNone;
    [tableView qyFunc_contentInsetAdjustmentBehavior];
    [containerView addSubview:tableView];
    self.tableView = tableView;
    
    tableView.contentInset = UIEdgeInsetsMake(0, 0, kScaleWidth(10), 0);
}

- (void)qyFunc_getDataWithRoom_id:(NSString *)room_id {
    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("live/egg/myHistory") pamameters:@{} qySucHandler:^(id  _Nonnull responseObject) {

        
        NSDictionary *data = [responseObject valueForKey:@"d"];




        
        NSArray *qyParm_listArray = [data valueForKey:@"list"];



        
        for (NSDictionary *dic in qyParm_listArray) {
            
            YZEEggTotalRecordModel *model = [YZEEggTotalRecordModel qyFunc_modelWithJson:dic];
            
            YZEEggTotalRecordLayout *layout = [[YZEEggTotalRecordLayout alloc] init];
            
            [layout qyFunc_layoutWithModel:model];
            
            [self.dataSourceArray addObject:layout];
            
        }
        
        [self.tableView reloadData];
        
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    }];
    
}




- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    
    return self.dataSourceArray.count;
}


- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    
    YZEEggTotalRecordCell *cell = [YZEEggTotalRecordCell qyFunc_cellWithTableView:tableView];
    
    YZEEggTotalRecordLayout *layout = self.dataSourceArray[indexPath.row];
    
    [cell qyFunc_setCellDataWithLayout:layout];
    
    return cell;
}

- (CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath {
    
    YZEEggTotalRecordLayout *layout = self.dataSourceArray[indexPath.row];
    
    return layout.cellHeight;
    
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

- (NSMutableArray *)dataSourceArray {
    
    if (!_dataSourceArray) {
        _dataSourceArray = [NSMutableArray array];
    }
    return _dataSourceArray;
}


- (void)layoutSubviews {
    [super layoutSubviews];
    
    CGFloat titleLabelH = kScaleWidth(18);
    CGFloat titleLabelX = 0;
    CGFloat titleLabelY = kScaleWidth(13);
    CGFloat titleLabelW = self.containerView.width - titleLabelX * 2;
    self.titleLabel.frame = CGRectMake(titleLabelX, titleLabelY, titleLabelW, titleLabelH);
    
    
    CGFloat detaileLabelX = titleLabelX;
    CGFloat detaileLabelY = self.titleLabel.bottom + kScaleWidth(6);
    CGFloat detaileLabelW = titleLabelW;
    CGFloat detaileLabelH = kScaleWidth(13);
    self.qyParm_detaileLabel.frame = CGRectMake(detaileLabelX, detaileLabelY, detaileLabelW, detaileLabelH);
    
    CGFloat closeButtonW = kScaleWidth(33);
    CGFloat closeButtonH = kScaleWidth(33);
    CGFloat closeButtonX = self.containerView.width - closeButtonW - kScaleWidth(6);
    CGFloat closeButtonY = kScaleWidth(6);
    self.qyParm_closeButton.frame = CGRectMake(closeButtonX, closeButtonY, closeButtonW, closeButtonH);
    
    
    CGFloat tableViewX = 0;
    CGFloat tableViewY = self.qyParm_detaileLabel.bottom + kScaleWidth(10);
    CGFloat tableViewW = self.containerView.width - tableViewX;
    CGFloat tableViewH = self.containerView.height - tableViewY - kSafeAreaBottomHeight;
    self.tableView.frame = CGRectMake(tableViewX, tableViewY, tableViewW, tableViewH);
}

@end
