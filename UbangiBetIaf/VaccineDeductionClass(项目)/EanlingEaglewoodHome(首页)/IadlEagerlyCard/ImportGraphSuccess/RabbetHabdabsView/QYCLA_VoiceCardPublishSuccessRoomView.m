
#import "QYCLA_VoiceCardPublishSuccessRoomView.h"
#import "QYCLA_RoomListBaseCell.h"
#import "QYCLA_VoiceRoomTool.h"
@interface YZEVoiceCardPublishSuccessRoomCell : QYCLA_RoomListBaseCell


@end

@implementation YZEVoiceCardPublishSuccessRoomCell

- (void)qyFunc_config {
    self.qyParm_onlineLabel.font = kGlobelRegularFont(9);
    self.roomNameLabel.font = kGlobelRegularFont(10);
    
    
    
    self.qyParm_typeLabel.font = kGlobelRegularFont(6);
    self.qyParm_nicknameLabel.font = kGlobelRegularFont(7);
    
    self.qyParm_typeLabel.hidden = YES;
    self.qyParm_nicknameLabel.hidden = YES;
    
    QYCLA_AmplitudeView *qyParm_amplitudeView = [[QYCLA_AmplitudeView alloc] init];
    qyParm_amplitudeView.qyParm_amplitudeSize = CGSizeMake(kScaleWidth(3) * 0.678, kScaleWidth(12) * 0.678);
    qyParm_amplitudeView.qyParm_amplitudeColor = kColor(0xffffff);
    qyParm_amplitudeView.qyParm_amplitudeCornerRadius =  kScaleWidth(1.5) * 0.678;
    qyParm_amplitudeView.qyParm_amplitudeInstanceWidth = kScaleWidth(5) * 0.678;
    qyParm_amplitudeView.qyParm_amplitudePosition = CGPointMake(0, kScaleWidth(10) * 0.678);
    [self.contentView addSubview:qyParm_amplitudeView];
    self.qyParm_amplitudeView = qyParm_amplitudeView;
    
    [qyParm_amplitudeView qyFunc_showAnimation];
    
}


- (void)qyFunc_setCellDataWithModel:(QYCLA_HomeCategoryModel *)model{
    [super qyFunc_setCellDataWithModel:model];
    
  
}

- (void)layoutSubviews {
    [super layoutSubviews];
    
    CGFloat roomNameLabelX = kScaleWidth(5);
    CGFloat roomNameLabelY = self.qyParm_coverImageView.bottom;
    CGFloat roomNameLabelW = self.width - roomNameLabelX * 2;
    CGFloat roomNameLabelH = self.height - roomNameLabelY;
    self.roomNameLabel.frame = CGRectMake(roomNameLabelX, roomNameLabelY, roomNameLabelW, roomNameLabelH);
    
}

@end




@interface QYCLA_VoiceCardPublishSuccessRoomView ()<UICollectionViewDataSource, UICollectionViewDelegate>

@property (nonatomic, weak) UILabel *titleLabel;
@property (nonatomic, weak) UIButton *qyParm_allButton;
@property (nonatomic, weak) UICollectionView *collectionView;
@property (nonatomic, strong) NSMutableArray *dataSourceArray;
@end
static NSString * reuseId = @"YZEVoiceCardPublishSuccessRoomCell";
@implementation QYCLA_VoiceCardPublishSuccessRoomView

- (instancetype)init {
    
    if (self = [super init]) {
        
        
        [self qyFunc_setUpView];
        
        [self qyFunc_getData];
    }
    return self;
}

- (void)qyFunc_setUpView {
    
    self.backgroundColor = kRGBColor(0xffffff, 0.9);
    
    UILabel *titleLabel= [[UILabel alloc] init];
    titleLabel.text = @"TA们都在这里嗨";
    titleLabel.textColor = kTitleColor222;
    titleLabel.font = kGlobelRegularFont(14);
    [self addSubview:titleLabel];
    self.titleLabel = titleLabel;
    
    
    UIButton *qyParm_allButton = [[UIButton alloc] init];
    [qyParm_allButton setTitle:@"查看全部" forState:UIControlStateNormal];
    [qyParm_allButton setTitleColor:kTitleColor666 forState:UIControlStateNormal];
    qyParm_allButton.titleLabel.font = kGlobelRegularFont(12);
    [qyParm_allButton addTarget:self action:@selector(qyFunc_more) forControlEvents:UIControlEventTouchUpInside];
    [self addSubview:qyParm_allButton];
    self.qyParm_allButton = qyParm_allButton;
    
    UICollectionViewFlowLayout *layout = [[UICollectionViewFlowLayout alloc] init];
    layout.itemSize = CGSizeMake(kScaleWidth(112), kScaleWidth(138));
    layout.sectionInset = UIEdgeInsetsMake(kScaleWidth(16), kScaleWidth(16), kScaleWidth(16), kScaleWidth(16));
    layout.minimumLineSpacing = kScaleWidth(12);
    layout.minimumInteritemSpacing = 0;

    UICollectionView *collectionView = [[UICollectionView alloc] initWithFrame:CGRectZero collectionViewLayout:layout];
    collectionView.backgroundColor = [UIColor clearColor];
    collectionView.dataSource = self;
    collectionView.delegate = self;
    [collectionView qyFunc_contentInsetAdjustmentBehavior];
    [collectionView registerClass:[YZEVoiceCardPublishSuccessRoomCell class] forCellWithReuseIdentifier:reuseId];
    [self addSubview:collectionView];
    self.collectionView = collectionView;
}


- (void)qyFunc_getData {
    
    
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    parameters[kHMD("location")] = kHMD("recommend");

    parameters[@"page"] = @(1);


    parameters[kHMD("pagesize")] = @(6);



    
    
    [[RequestManager shareInstance] qyFunc_requestWithPath:qyParm_MCOHomeCategory pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {
        
        NSDictionary *data = [responseObject valueForKey:@"d"];




        NSArray *list = [data valueForKey:@"list"];



        
        [self.dataSourceArray removeAllObjects];
  
        for (NSDictionary *dic in list) {
    
            QYCLA_HomeCategoryModel *model = [QYCLA_HomeCategoryModel qyFunc_modelWithJson:dic];
            model.proportion = 0.678;
            
            [self.dataSourceArray addObject:model];
            
        }
        
        [self.collectionView reloadData];
        
    } qyFiaHandler:^(NSError * _Nonnull error) {
       
    } qyParm_endRefresh:^{
      
    } showLoading:NO];
    
}

- (NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section {
    return self.dataSourceArray.count;
}

- (UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath {
    
    YZEVoiceCardPublishSuccessRoomCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:reuseId forIndexPath:indexPath];
    
    QYCLA_HomeCategoryModel *model = self.dataSourceArray[indexPath.item];
    
    [cell qyFunc_setCellDataWithModel:model];
    
    return cell;
}


- (void)collectionView:(UICollectionView *)collectionView didSelectItemAtIndexPath:(NSIndexPath *)indexPath {
    
    QYCLA_HomeCategoryModel *model = self.dataSourceArray[indexPath.item];
    
    NSString *room_id = model.room_id;
    
    
    [QYCLA_VoiceRoomTool qyFunc_userEnterRoomWithCurrentController:[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor] inviteUserId:@"" room_id:room_id room_password:@"" qySucHandler:^(id  _Nonnull responseObject) {




        
        
        
    }];
}



- (void)qyFunc_more {
    UIViewController *vc = [QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor];
    vc.tabBarController.selectedIndex = 1;
    [vc.navigationController popToRootViewControllerAnimated:NO];
}


- (void)layoutSubviews {
    [super layoutSubviews];
    
    CGFloat titleLabelX = kScaleWidth(16);
    CGFloat titleLabelY = kScaleWidth(19);
    CGFloat titleLabelW = self.width - titleLabelX * 2;
    CGFloat titleLabelH = kScaleWidth(26);
    self.titleLabel.frame = CGRectMake(titleLabelX, titleLabelY, titleLabelW, titleLabelH);
    
    
    CGFloat allButtonY = titleLabelY;
    CGFloat allButtonW = [self.qyParm_allButton.titleLabel.text qyFunc_sizeWithFont:self.qyParm_allButton.titleLabel.font].width;
    CGFloat allButtonH = titleLabelH;
    CGFloat allButtonX = self.width - allButtonW - titleLabelX;
    self.qyParm_allButton.frame = CGRectMake(allButtonX, allButtonY, allButtonW, allButtonH);
    
    
    CGFloat collectionViewX = 0;
    CGFloat collectionViewY = self.titleLabel.bottom;
    CGFloat collectionViewW = self.width - collectionViewX * 2;
    CGFloat collectionViewH = self.height - collectionViewY;
    self.collectionView.frame = CGRectMake(collectionViewX, collectionViewY, collectionViewW, collectionViewH);
    
}

- (NSMutableArray *)dataSourceArray {
    
    if (!_dataSourceArray) {
        _dataSourceArray = [NSMutableArray array];
    }
    return _dataSourceArray;
}

@end
