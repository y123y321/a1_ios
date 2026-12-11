
#import "QYCLA_LiveEndAllShowView.h"
#import "QYCLA_YZEHomePartyCollectionCell.h"
#import "WHC_AutoLayout.h"
#import "LEEAlert.h"
#import "QYCLA_VoiceRoomBaseModel.h"
#import "QYCLA_VoiceRoomTool.h"

@interface QYCLA_LiveEndAllShowView()<UICollectionViewDelegate,UICollectionViewDataSource>

@property (nonatomic, weak) UICollectionView *collectionView;
@property (nonatomic, strong) NSMutableArray *dataSourceArray;


@end


@implementation QYCLA_LiveEndAllShowView
- (instancetype)initWithFrame:(CGRect)frame{
    if (self = [super initWithFrame:frame]) {
        [self setupView];
    }
    return self;
}



- (void)setupView {
    UILabel *lab = [UILabel new];
    [self addSubview:lab];
    NSMutableAttributedString *attr = [QYCLA_YZEGlobalTool qyFunc_markString:@"直播已结束\n" color:kTitleColor222 font:kGlobelRegularFont(16)];
    [attr appendAttributedString:[QYCLA_YZEGlobalTool qyFunc_markString:@"去其它直播间逛逛~" color:kTitleColor999 font:kGlobelRegularFont(12)]];
    attr.yy_alignment = NSTextAlignmentCenter;
    lab.numberOfLines = 0;
    lab.attributedText = attr;
    lab.whc_CenterX(0).whc_TopSpace(kMargin16);
    
    UIButton *but = [UIButton new];
    [but setBackgroundImage:[QYCLA_Image qyFunc_imageNamed:kHMD("navigationbar_close")] forState:UIControlStateNormal];

    [but addTarget:self action:@selector(close) forControlEvents:UIControlEventTouchUpInside];
    [self addSubview:but];
    but.whc_RightSpace(14).whc_TopSpace(14).whc_Size(18, 18);

    
    UICollectionViewFlowLayout *layout = [[UICollectionViewFlowLayout alloc] init];
    layout.scrollDirection = UICollectionViewScrollDirectionVertical;
    layout.itemSize = CGSizeMake(kScaleWidth(107), kScaleWidth(150));
    UICollectionView *collectionView = [[UICollectionView alloc] initWithFrame:CGRectMake(kMargin15, 0, kWidth - kMargin15, kHeight - kNavigationBarHeight) collectionViewLayout:layout];
    collectionView.dataSource = self;
    collectionView.delegate = self;
    collectionView.showsHorizontalScrollIndicator = NO;
    collectionView.backgroundColor = kColor(0xFFFFFF);
    [collectionView qyFunc_contentInsetAdjustmentBehavior];
    collectionView.bounces = false;
    [collectionView registerNib:[UINib nibWithNibName:resid bundle:nil] forCellWithReuseIdentifier:kHMD("FIVEFIVECLAS_YZEHomePartyCollectionCell")];


    [self addSubview:collectionView];
    self.collectionView = collectionView;
    
    collectionView.whc_Size(kScaleWidth(107) *2 + kScaleWidth(30), kScaleWidth(340)).whc_CenterX(0).whc_TopSpaceToView(kMargin16, lab);
}

- (void)setDataArr:(NSArray *)arr{
    [self.dataSourceArray removeAllObjects];
    [self.dataSourceArray addObjectsFromArray:arr];
    [self.collectionView reloadData];
}


- (NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section {
    return self.dataSourceArray.count;
}

- (UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath {
    
    YZELiveRecommendModel *model = self.dataSourceArray[indexPath.row];
    QYCLA_YZEHomePartyCollectionCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:kHMD("FIVEFIVECLAS_YZEHomePartyCollectionCell") forIndexPath:indexPath];


    [cell qyFunc_setCellDataWithModel2:model];
    return cell;
}

- (void)collectionView:(UICollectionView *)collectionView didSelectItemAtIndexPath:(NSIndexPath *)indexPath {
    [LEEAlert closeWithCompletionBlock:^{
        QYCLA_VoiceRoomBaseModel *model = self.dataSourceArray[indexPath.row];
        NSString *room_id = model.room_id;
        [QYCLA_VoiceRoomTool qyFunc_userEnterRoomWithCurrentController:[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor] inviteUserId:@"" room_id:room_id room_password:@"" qySucHandler:^(id  _Nonnull responseObject) {




            
        }];
    }];
}



- (void)layoutSubviews {
    [super layoutSubviews];
}

- (NSMutableArray *)dataSourceArray {
    if (!_dataSourceArray) {
        _dataSourceArray = [NSMutableArray array];
    }
    return _dataSourceArray;
}


- (void)close {
    [LEEAlert closeWithCompletionBlock:^{
    }];
}

@end
