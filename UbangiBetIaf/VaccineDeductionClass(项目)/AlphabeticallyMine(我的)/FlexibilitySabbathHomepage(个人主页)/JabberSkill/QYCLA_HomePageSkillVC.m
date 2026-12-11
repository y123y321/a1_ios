
#import "QYCLA_HomePageSkillVC.h"
#import "JXPagerView.h"
#import "WHC_AutoLayout.h"
#import "QYCLA_HomePageBaseModel.h"

#import "WHomePageSkillView.h"


#import "QYCLA_CZHAvRelationTool.h"
#import "QYCLA_CZHAudioPlayer.h"
#import "QYCLA_YZESkillSharingUserDetailController.h"


@interface QYCLA_HomePageSkillVC ()<JXPagerViewListViewDelegate,UICollectionViewDelegate,UICollectionViewDataSource>
@property (nonatomic, copy) void(^scrollCallback)(UIScrollView *scrollView);

@property(nonatomic, strong) NSArray *dataArr2;
@property (nonatomic, strong) NSIndexPath *qyParm_playIndexPath;
@property(nonatomic, strong) UICollectionView *collectionView;
@property(nonatomic, strong) NSArray *dataArr;


@property(nonatomic, strong) NSArray *colorArr;
@end

@implementation QYCLA_HomePageSkillVC

- (void)viewDidLoad {
    [super viewDidLoad];
    [self setupUI];
    MJWeakSelf
    [QYCLA_MGJRouter registerURLPattern:kHMD("voice_stop3") toHandler:^(NSDictionary *routerParameters) {

        [weakSelf qyFunc_pauseVoice];
    }];
}


- (void)setDataArr:(NSArray *)dataArr{
    _dataArr = dataArr;
        [self.view viewWithTag:888].hidden = dataArr.count != 0;
    self.dataArr2 = [NSArray yy_modelArrayWithClass:[YZESkillSharingCategoryUserModel class] json:[dataArr yy_modelToJSONString]];
    [self.collectionView reloadData];
}

- (void)setQyParm_baseModel:(QYCLA_HomePageBaseModel *)qyParm_baseModel{
    _qyParm_baseModel = qyParm_baseModel;

    self.dataArr = qyParm_baseModel.technician_list;
}


- (void)setupUI {

    UICollectionViewFlowLayout *layout = [[UICollectionViewFlowLayout alloc] init];
    layout.scrollDirection = UICollectionViewScrollDirectionVertical;
    layout.itemSize = CGSizeMake(kScaleWidth(343), kScaleWidth(195));
    layout.minimumLineSpacing = kScaleWidth(24);
    UICollectionView *collectionView = [[UICollectionView alloc] initWithFrame:CGRectMake(0, 0, kWidth , kHeight - kNavigationBarHeight) collectionViewLayout:layout];
    collectionView.dataSource = self;
    collectionView.delegate = self;
    collectionView.showsHorizontalScrollIndicator = NO;
    [collectionView registerClass:[WHomePageSkillCell class] forCellWithReuseIdentifier:kHMD("WHomePageSkillCell")];

    collectionView.backgroundColor = [UIColor clearColor];
    [collectionView qyFunc_contentInsetAdjustmentBehavior];
    collectionView.contentInset = UIEdgeInsetsMake(0, 0, 60 + kSafeAreaBottomHeight, 0);
    self.collectionView = collectionView;
    [self.view addSubview:collectionView];
    [collectionView whc_AutoSize:0 top:kScaleWidth(10) right:0 bottom:0];

    UIButton *but = [UIButton new];
    but.backgroundColor = kLineColor;
    [self.view addSubview:but];
    but.tag = 888;
    [but setImage:kIMAGEMake(kHMD("icon_apply")) forState:UIControlStateNormal];

    [but.titleLabel setFont:kGlobelMediumFont(14)];
    [but setTitleColor:kTitleColor222 forState:UIControlStateNormal];
    [but setTitle:@" 申请成为小耳朵" forState:UIControlStateNormal];
    but.hidden = true;
    but.whc_Size(kScaleWidth(215), kScaleWidth(40)).whc_CenterX(0).whc_TopSpace(kMargin16);
    kCornerViewBorderRadius(but, kScaleWidth(20), 0, [UIColor clearColor]);
    [but addBlockForControlEvents:UIControlEventTouchUpInside block:^(id  _Nonnull sender) {
        
        [QYCLA_YZEGlobalTool cofigSkillVCModel:nil];
        
    }];
}




- (NSInteger)numberOfSectionsInCollectionView:(UICollectionView *)collectionView {
    return 1 ;
}

- (NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section {
    return self.dataArr.count;
}

- (UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath {

    WHomePageSkillCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:kHMD("WHomePageSkillCell") forIndexPath:indexPath];

    [cell setModel:self.dataArr[indexPath.row]];
    cell.qyParm_userModle = self.dataArr2[indexPath.row];
    MJWeakSelf
    cell.qyParm_playVoiceHandler = ^{
        [weakSelf qyFunc_didTouchToPlayVoiceWithIndexPath:indexPath];
    };

    return cell;
}

- (void)collectionView:(UICollectionView *)collectionView didSelectItemAtIndexPath:(NSIndexPath *)indexPath{
    QYCLA_YZESkillSharingUserDetailController *person = [[QYCLA_YZESkillSharingUserDetailController alloc] init];
    person.model = self.dataArr2[indexPath.row];
    [[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor].navigationController pushViewController:person animated:YES];

}



- (void)qyFunc_didTouchToPlayVoiceWithIndexPath:(NSIndexPath *)indexPath {
    if (self.qyParm_playIndexPath == nil || self.qyParm_playIndexPath == indexPath) {
        [QYCLA_MGJRouter openURL:kHMD("voice_stop1")];

        [QYCLA_MGJRouter openURL:kHMD("voice_stop2")];

        self.qyParm_playIndexPath = indexPath;
        return;
    }
    WHomePageSkillCell *cell = (WHomePageSkillCell *)[self.collectionView cellForItemAtIndexPath:self.qyParm_playIndexPath];
    [cell qyFunc_changgeVoiceViewPlaying:false];
    self.qyParm_playIndexPath = indexPath;
}

- (void)qyFunc_pauseVoice{
    if (self.qyParm_playIndexPath != nil) {
        WHomePageSkillCell *cell = (WHomePageSkillCell *)[self.collectionView cellForItemAtIndexPath:self.qyParm_playIndexPath];
        [cell qyFunc_changgeVoiceViewPlaying:false];
    }
}

- (NSArray *)colorArr{
    if (!_colorArr) {
        _colorArr = @[];
    }
    return _colorArr;
}




- (void)scrollViewDidScroll:(UIScrollView *)scrollView {
    if (self.scrollCallback) {
        self.scrollCallback(scrollView);
    }
}

- (UIScrollView *)listScrollView {
    return self.collectionView;
}

- (void)listViewDidScrollCallback:(void (^)(UIScrollView *))qyParm_callback {
    self.scrollCallback = qyParm_callback;
}

- (UIView *)listView{
    return self.view;
}

@end
