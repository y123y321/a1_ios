
#define COLUMN_COUNT 2

#define ITEM_HEIGHT  kScaleWidth(28)
#define MINI_LINE_SPACE  kScaleWidth(20)

#import "QYCLA_VoiceRoomTagsView.h"
#import "QYCLA_VoiceRoomBaseController.h"
#import "QYCLA_CustomButton.h"
#import "QYCLA_VoiceRoomBaseModel.h"

@interface YZEVoiceRoomTagsModel : NSObject
@property (nonatomic, assign) BOOL isSelect;
@property (nonatomic, copy) NSString *selectImageName;
@property (nonatomic, strong) UIColor *titleColor;
@property (nonatomic, strong) UIColor *backgroundColor;
@property (nonatomic, copy) NSString *title;
@property (nonatomic, copy) NSString *type;

@end

@implementation YZEVoiceRoomTagsModel

+ (instancetype)qyFunc_modelWithTitle:(NSString *)title type:(NSString *)type qyParm_selectImageName:(NSString *)qyParm_selectImageName titleColor:(UIColor *)titleColor backgroundColor:(UIColor *)backgroundColor {
    
    YZEVoiceRoomTagsModel *model = [[YZEVoiceRoomTagsModel alloc] init];
    model.title = title;
    model.type = type;
    model.selectImageName = qyParm_selectImageName;
    model.titleColor = titleColor;
    model.backgroundColor = backgroundColor;
    model.isSelect = NO;
    
    return model;
}

@end

@interface YZEVoiceRoomTagsCell : UICollectionViewCell

@property (nonatomic, weak) UIImageView *qyParm_selectImageView;
@property (nonatomic, weak) UILabel *titleLabel;

@end

@implementation YZEVoiceRoomTagsCell

- (instancetype)initWithFrame:(CGRect)frame {
    
    if (self = [super initWithFrame:frame]) {
        [self qyFunc_setUpView];
    }
    return self;
}

- (void)qyFunc_setUpView {
    
    UIImageView *qyParm_selectImageView = [[UIImageView alloc] init];
    [self.contentView addSubview:qyParm_selectImageView];
    self.qyParm_selectImageView = qyParm_selectImageView;
    
    UILabel *titleLabel = [[UILabel alloc] init];
    titleLabel.font = kGlobelRegularFont(12);
    [self.contentView addSubview:titleLabel];
    self.titleLabel = titleLabel;
    
}

- (void)qyFunc_setCellDataWithModel:(YZEVoiceRoomTagsModel *)model {
    
    if (model.isSelect == NO) {
        self.qyParm_selectImageView.image = [QYCLA_Image qyFunc_imageNamed:kHMD("room_category_select_no")];

    } else {
        self.qyParm_selectImageView.image = [QYCLA_Image qyFunc_imageNamed:model.selectImageName];
    }
    
    self.titleLabel.text = model.title;
    self.backgroundColor = model.backgroundColor;
    self.titleLabel.textColor = model.titleColor;
    
}

- (void)layoutSubviews {
    [super layoutSubviews];
    
    [self qyFunc_cornerAllCornersWithCornerRadius:self.height * 0.5];
    
    CGFloat selectImageViewW = kScaleWidth(12);
    CGFloat selectImageViewH = kScaleWidth(12);
    CGFloat selectImageViewX = kScaleWidth(10);
    CGFloat selectImageViewY = (self.height - selectImageViewH) * 0.5;
    self.qyParm_selectImageView.frame = CGRectMake(selectImageViewX, selectImageViewY, selectImageViewW, selectImageViewH);
    
    CGFloat titleLabelX = kScaleWidth(36);
    CGFloat titleLabelY = 0;
    CGFloat titleLabelW = self.width - titleLabelX - selectImageViewX;
    CGFloat titleLabelH = self.height;
    self.titleLabel.frame = CGRectMake(titleLabelX, titleLabelY, titleLabelW, titleLabelH);
}

@end


@interface QYCLA_VoiceRoomTagsView ()<UICollectionViewDataSource, UICollectionViewDelegate>
@property (nonatomic, weak) QYCLA_VoiceRoomBaseController *qyParm_currentVc;
@property (nonatomic, weak) UIView *containerView;
@property (nonatomic, weak) UILabel *titleLabel;
@property (nonatomic, weak) UIButton *qyParm_closeButton;
@property (nonatomic, weak) UIButton *qyParm_exchangeButton;
@property (nonatomic, weak) QYCLA_CustomButton *qyParm_roomSetButton;
@property (nonatomic, weak) UICollectionView *collectionView;
@property (nonatomic, strong) NSArray <YZEVoiceRoomTagsModel *>*dataSourceArray;
@property (nonatomic, strong) NSIndexPath *qyParm_selectIndexPath;

@property (nonatomic, strong) QYCLA_VoiceRoomBaseModel *qyParm_baseModel;
@end
static NSString * const reuseId = @"YZEVoiceRoomTagsCell";
@implementation QYCLA_VoiceRoomTagsView

+ (instancetype)qyFunc_tagsViewWithCurrentVc:(QYCLA_VoiceRoomBaseController *)qyParm_currentVc {
    
    
    CGFloat viewH = qyParm_currentVc.view.height;
    CGFloat viewX = 0;
    CGFloat viewY = kHeight - viewH;
    CGFloat viewW = qyParm_currentVc.view.width;
    CGRect viewF = CGRectMake(viewX, viewY, viewW, viewH);
    
    QYCLA_VoiceRoomTagsView *view = [[QYCLA_VoiceRoomTagsView alloc] initWithFrame:viewF qyParm_currentVc:qyParm_currentVc];
    
    return view;
}

- (instancetype)initWithFrame:(CGRect)frame qyParm_currentVc:(QYCLA_VoiceRoomBaseController *)qyParm_currentVc {
    
    if (self = [super initWithFrame:frame]) {
        
        self.qyParm_currentVc = qyParm_currentVc;
        
        [self qyFunc_setUpView];
        
        [self qyFunc_showView];

    }
    return self;
}

- (void)qyFunc_setUpView {
    
    UIView *containerView = [[UIView alloc] init];
    containerView.backgroundColor = kColor(0xffffff);
    [self addSubview:containerView];
    self.containerView = containerView;
    
    UILabel *titleLabel = [[UILabel alloc] init];
    titleLabel.text = @"房间标签";
    titleLabel.textAlignment = NSTextAlignmentCenter;
    titleLabel.font = kGlobelMediumFont(17);
    titleLabel.textColor = kTitleColor222;
    [containerView addSubview:titleLabel];
    self.titleLabel = titleLabel;
    
    UIButton *qyParm_closeButton = [[UIButton alloc] init];
    [qyParm_closeButton setImage:[QYCLA_Image qyFunc_imageNamed:kHMD("room_close_button")] forState:UIControlStateNormal];

    [qyParm_closeButton addTarget:self action:@selector(qyFunc_hideView) forControlEvents:UIControlEventTouchUpInside];
    [containerView addSubview:qyParm_closeButton];
    self.qyParm_closeButton = qyParm_closeButton;
    
    
    UICollectionViewFlowLayout *layout = [[UICollectionViewFlowLayout alloc] init];
    layout.itemSize = CGSizeMake(kScaleWidth(80), ITEM_HEIGHT);
    layout.minimumLineSpacing = MINI_LINE_SPACE;
    layout.minimumInteritemSpacing = 0;
    
    
    UICollectionView *collectionView = [[UICollectionView alloc] initWithFrame:CGRectZero collectionViewLayout:layout];
    collectionView.backgroundColor = kColor(0xffffff);
    collectionView.contentInset = UIEdgeInsetsMake(0, kScaleWidth(52), 0, kScaleWidth(52));
    [collectionView qyFunc_contentInsetAdjustmentBehavior];
    collectionView.dataSource = self;
    collectionView.delegate = self;
    [collectionView registerClass:[YZEVoiceRoomTagsCell class] forCellWithReuseIdentifier:reuseId];
    [containerView addSubview:collectionView];
    self.collectionView = collectionView;
    
    UIButton *qyParm_exchangeButton = [[UIButton alloc] init];
    [qyParm_exchangeButton setTitle:@"确认切换" forState:UIControlStateNormal];
    [qyParm_exchangeButton setTitleColor:kColor(0xffffff) forState:UIControlStateNormal];
    qyParm_exchangeButton.titleLabel.font = kGlobelRegularFont(14);
    qyParm_exchangeButton.backgroundColor = kThemeColor;
    [qyParm_exchangeButton addTarget:self action:@selector(qyFunc_sureExchange) forControlEvents:UIControlEventTouchUpInside];
    [containerView addSubview:qyParm_exchangeButton];
    self.qyParm_exchangeButton = qyParm_exchangeButton;
    
    QYCLA_CustomButton *qyParm_roomSetButton = [[QYCLA_CustomButton alloc] init];
    qyParm_roomSetButton.margin = kScaleWidth(16);
    qyParm_roomSetButton.qyParm_customType = YZECustomTypeTitleLeftImageRightCenter;
    [qyParm_roomSetButton setImage:[QYCLA_Image qyFunc_imageNamed:kHMD("room_category_room_set")] forState:UIControlStateNormal];

    [qyParm_roomSetButton setTitle:@"房间更多设置" forState:UIControlStateNormal];
    qyParm_roomSetButton.titleLabel.font = kGlobelRegularFont(12);
    [qyParm_roomSetButton setTitleColor:kThemeColor forState:UIControlStateNormal];
    [qyParm_roomSetButton addTarget:self action:@selector(qyFunc_roomSet) forControlEvents:UIControlEventTouchUpInside];
    [containerView addSubview:qyParm_roomSetButton];
    self.qyParm_roomSetButton = qyParm_roomSetButton;
    
}

- (void)qyFunc_setTagsViewDataWithModel:(QYCLA_VoiceRoomBaseModel *)qyParm_baseModel {
    self.qyParm_baseModel = qyParm_baseModel;
    NSInteger select = -1;
    
    for (NSInteger i = 0; i < self.dataSourceArray.count; i++) {
        
        YZEVoiceRoomTagsModel *tagsModel = self.dataSourceArray[i];
        
        if ([tagsModel.type isEqualToString:qyParm_baseModel.room_category]) {
            
            select = i;
            
        }
        
    }
    
    if (select >= 0) {
        [self collectionView:self.collectionView didSelectItemAtIndexPath:[NSIndexPath indexPathForItem:select inSection:0]];
    }
    
    
}


- (NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section {
    return self.dataSourceArray.count;
}

- (UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath {
    
    YZEVoiceRoomTagsCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:reuseId forIndexPath:indexPath];
    
    YZEVoiceRoomTagsModel *model = self.dataSourceArray[indexPath.row];
    
    [cell qyFunc_setCellDataWithModel:model];
    
    return cell;
}

- (void)collectionView:(UICollectionView *)collectionView didSelectItemAtIndexPath:(NSIndexPath *)indexPath {
  
    if (self.qyParm_selectIndexPath != nil) {
        if (indexPath.item == self.qyParm_selectIndexPath.item) {
            return;
        }
    }

    for (YZEVoiceRoomTagsModel *model in self.dataSourceArray) {
        
        
        model.isSelect = NO;
        
    }
 
    YZEVoiceRoomTagsModel *newModel = self.dataSourceArray[indexPath.item];
    newModel.isSelect = YES;

    [self.collectionView reloadData];
    

    self.qyParm_selectIndexPath = indexPath;
    
}

- (void)qyFunc_roomSet {
    
    [self qyFunc_hideView];
    
    [QYCLA_MGJRouter openURL:qyParm_MCORoomPushToResetRouter];
    
}

- (void)qyFunc_sureExchange {
    
    YZEVoiceRoomTagsModel *selectModel = self.dataSourceArray[self.qyParm_selectIndexPath.item];

    NSString *originCategory = self.qyParm_baseModel.room_category;
    
    if ([originCategory isEqualToString:selectModel.type]) {
        
        [self qyFunc_hideView];
        return;
    }
    
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    parameters[kHMD("only_room_category")] = @"Y";




    parameters[kHMD("room_category")] = selectModel.type;

    parameters[@"room_id"] = self.qyParm_baseModel.room_id;



    if ([self.qyParm_baseModel.room_background integerValue] <= 3 && [self.qyParm_baseModel.room_background integerValue] > 0) {
        
        parameters[kHMD("room_background")] = self.qyParm_baseModel.room_background;

        
    } else {
        parameters[kHMD("room_background")] = @"1";




    }
   
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("live/room/updateSetting") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

        
  
        [self qyFunc_hideView];
        
        NSString *message = [responseObject valueForKey:@"m"];




        
        [Toast showTipsViewWithString:message];
        
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    } showLoading:YES];
    
    
    
    
}

- (void)qyFunc_showView {
    
    [self.qyParm_currentVc.view addSubview:self];
    
    self.containerView.alpha = 0;
    [UIView animateWithDuration:0.3 animations:^{
        
        self.containerView.alpha = 1;
        
    }];
}

- (void)qyFunc_hideView {
    
    [UIView animateWithDuration:0.3 animations:^{
        
        self.containerView.alpha = 0;
        
    } completion:^(BOOL finished) {
        [self removeFromSuperview];
    }];
}

- (void)layoutSubviews {
    [super layoutSubviews];
    
    
    CGFloat containerViewW = kScaleWidth(300);
    CGFloat containerViewX = (self.width - containerViewW) * 0.5;



    CGFloat titleLabelX = 0;
    CGFloat titleLabelY = 0;
    CGFloat titleLabelW = containerViewW;
    CGFloat titleLabelH = kScaleWidth(57);
    self.titleLabel.frame = CGRectMake(titleLabelX, titleLabelY, titleLabelW, titleLabelH);
    

    
    CGFloat closeButtonY = kScaleWidth(8);
    CGFloat closeButtonW = kScaleWidth(20);
    CGFloat closeButtonH = kScaleWidth(20);
    CGFloat closeButtonX = containerViewW - closeButtonW - kScaleWidth(20);
    self.qyParm_closeButton.frame = CGRectMake(closeButtonX, closeButtonY, closeButtonW, closeButtonH);
    
    NSInteger line = (self.dataSourceArray.count + COLUMN_COUNT - 1) / COLUMN_COUNT;
    
    CGFloat collectionViewX = 0;
    CGFloat collectionViewY = self.titleLabel.bottom + kScaleWidth(8);
    CGFloat collectionViewW = containerViewW;
    CGFloat collectionViewH = line * (ITEM_HEIGHT + MINI_LINE_SPACE) - MINI_LINE_SPACE;
    self.collectionView.frame = CGRectMake(collectionViewX, collectionViewY, collectionViewW, collectionViewH);
    
    
    CGFloat exchangeButtonW = kScaleWidth(140);
    CGFloat exchangeButtonH = kScaleWidth(35);
    CGFloat exchangeButtonX = (containerViewW - exchangeButtonW) * 0.5;
    CGFloat exchangeButtonY = self.collectionView.bottom + kScaleWidth(45);
    self.qyParm_exchangeButton.frame = CGRectMake(exchangeButtonX, exchangeButtonY, exchangeButtonW, exchangeButtonH);
    [self.qyParm_exchangeButton qyFunc_cornerAllCornersWithCornerRadius:exchangeButtonH * 0.5];
    
    
    CGFloat roomSetButtonX = 0;
    CGFloat roomSetButtonY = self.qyParm_exchangeButton.bottom + kScaleWidth(10);
    CGFloat roomSetButtonW = containerViewW;
    CGFloat roomSetButtonH = kScaleWidth(14);
    self.qyParm_roomSetButton.frame = CGRectMake(roomSetButtonX, roomSetButtonY, roomSetButtonW, roomSetButtonH);
    
    
    CGFloat containerViewH = self.qyParm_roomSetButton.bottom + kScaleWidth(35);
    CGFloat containerViewY = (self.height - containerViewH) * 0.5;
    self.containerView.frame = CGRectMake(containerViewX, containerViewY, containerViewW, containerViewH);
    [self.containerView qyFunc_cornerAllCornersWithCornerRadius:kScaleWidth(8)];
    
}

- (NSArray<YZEVoiceRoomTagsModel *> *)dataSourceArray {
    
    if (!_dataSourceArray) {
        
        NSArray <YZERoomCategoryTypeModel *>*array = [QYCLA_YZEGlobalTool qyFunc_getRoomCategoryTypeArray];
        NSMutableArray *templeArray = [NSMutableArray array];
        for (YZERoomCategoryTypeModel * model in array) {
            if ([model.type isEqualToString:qyParm_MCORoomTagLive]) {
                continue;
            }
            YZEVoiceRoomTagsModel *tagsModel = [YZEVoiceRoomTagsModel qyFunc_modelWithTitle:model.title type:model.type qyParm_selectImageName:[NSString stringWithFormat:@"room_category_%@_select_yes", model.type] titleColor:model.titleColor backgroundColor:model.backgroundColor];
            
            [templeArray addObject:tagsModel];
        }
        
        _dataSourceArray = [templeArray copy];
    }
    return _dataSourceArray;
}


@end
