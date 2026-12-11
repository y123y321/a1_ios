
#import "WHomePageRoomView.h"
#import "WHC_AutoLayout.h"
#import "QYCLA_VoiceRoomTool.h"
#import "QYCLA_HomeCategoryModel.h"






@interface WHomePageRoomCell : UICollectionViewCell
@property(nonatomic, copy) NSString *user_id;

@property(nonatomic, weak) QYCLA_BUserImageView *roomCoverImg;

@property(nonatomic, weak) UILabel *roomNameLab;


@property(nonatomic, weak) UILabel *qyParm_roomNumLab;


@property(nonatomic, weak) UILabel *qyParm_categoryLab;
@property(nonatomic, weak) UILabel *qyParm_roomTypeLab;
@property(nonatomic, weak) UILabel *qyParm_pkTitle_ImgView;
@property(nonatomic, weak) UIImageView *qyParm_rank_ImgView;

@property(nonatomic, weak) UIImageView *qyParm_lockImageView;


@property(nonatomic, weak) UIButton *qyParm_outmgrBtn;


- (void)setModel:(QYCLA_HomeCategoryModel *)model;

@end

@implementation WHomePageRoomCell

- (instancetype)initWithFrame:(CGRect)frame {
    
    if (self = [super initWithFrame:frame]) {
        [self setupUI];
        self.contentView.backgroundColor = kLineColor;
        
        [self.roomCoverImg qyFunc_cornerAllCornersWithCornerRadius:kScaleWidth(6)];
        [self.qyParm_categoryLab qyFunc_cornerAllCornersWithCornerRadius:kScaleWidth(3)];
        [self.qyParm_roomTypeLab qyFunc_cornerAllCornersWithCornerRadius:kScaleWidth(3)];
        [self.qyParm_outmgrBtn qyFunc_cornerAllCornersWithCornerRadius:kScaleWidth(9)];

    }
    return self;
}
- (void)setupUI {

    QYCLA_BUserImageView *coverImg = [[QYCLA_BUserImageView alloc] init];
    coverImg.contentMode = UIViewContentModeScaleAspectFill;

    self.roomCoverImg = coverImg;
    [self.contentView addSubview:coverImg];
    
    UILabel *lab2 = [UILabel new];
    lab2.textColor = kTitleColor222;
    lab2.font = kGlobelMediumFont(14);
    self.roomNameLab = lab2;
    [self.contentView addSubview:lab2];

    
    
    UILabel *lab24 = [UILabel new];
    lab24.textColor = kTitleColor999;
    lab24.font = kGlobelMediumFont(12);
    self.qyParm_roomNumLab = lab24;
    [self.contentView addSubview:lab24];

    
    UILabel *qyParm_categoryLab = [UILabel new];
    qyParm_categoryLab.textAlignment = NSTextAlignmentCenter;
    qyParm_categoryLab.textColor = kTitleColor999;
    qyParm_categoryLab.font = kGlobelRegularFont(10);
    qyParm_categoryLab.backgroundColor = kLineColor;
    [self.contentView addSubview:qyParm_categoryLab];
    self.qyParm_categoryLab = qyParm_categoryLab;

    
    UILabel *categoryLab2 = [UILabel new];
    categoryLab2.textAlignment = NSTextAlignmentCenter;
    categoryLab2.textColor = kTitleColor999;
    categoryLab2.font = kGlobelRegularFont(10);
    categoryLab2.backgroundColor = kLineColor;
    [self.contentView addSubview:categoryLab2];
    self.qyParm_roomTypeLab = categoryLab2;

    
    UIImageView *roomBg = [UIImageView new];
    [self.contentView addSubview:roomBg];
    self.qyParm_rank_ImgView = roomBg;
    

    

    
    
    UIImageView *qyParm_lockImageView = [[UIImageView alloc] init];
    qyParm_lockImageView.image = [QYCLA_Image qyFunc_imageNamed:kHMD("voice_room_home_lock_icon")];

    [self.contentView addSubview:qyParm_lockImageView];
    self.qyParm_lockImageView = qyParm_lockImageView;


    UIButton *outBnt = [UIButton new];
    [outBnt setTitle:@"退出管理" forState:UIControlStateNormal];
    [outBnt.titleLabel setFont:kGlobelRegularFont(10)];
    [outBnt setTitleColor:kThemeColor forState:UIControlStateNormal];
    [outBnt setBackgroundColor:kThemeAlphaColor(0.1)];
    [self.contentView addSubview:outBnt];
    self.qyParm_outmgrBtn = outBnt;
    outBnt.hidden = true;
    
    coverImg.whc_Size(kScaleWidth(68), kScaleWidth(68)).whc_LeftSpace(kScaleWidth(8)).whc_CenterY(0);
    
    qyParm_lockImageView.whc_SizeEqualView(coverImg).whc_CenterToView(CGPointZero, coverImg);
    
    lab2.whc_TopSpaceEqualView(coverImg).whc_LeftSpaceToView(kScaleWidth(8), coverImg).whc_RightSpace(kScaleWidth(5));
    lab24.whc_BottomSpaceEqualView(coverImg).whc_LeftSpaceEqualView(lab2).whc_RightSpace(0);
    
    roomBg.whc_CenterY(0).whc_LeftSpaceEqualView(lab2).whc_Size(0, kScaleWidth(14));

    qyParm_categoryLab.whc_CenterY(0).whc_LeftSpaceToView(2, roomBg).whc_Size(kScaleWidth(34), kScaleWidth(18));
    
    categoryLab2.whc_CenterY(0).whc_LeftSpaceToView(8, qyParm_categoryLab).whc_Height(kScaleWidth(18)).whc_Width(kScaleWidth(54));
    
    
    outBnt.whc_Height(kScaleWidth(18)).whc_Width(kScaleWidth(56)).whc_RightSpace(kScaleWidth(8)).whc_BottomSpace(kScaleWidth(8));

    
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.02 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        self.contentView.layer.borderWidth = 1;
        self.contentView.layer.borderColor = [UIColor colorWithRed:244/255.0 green:245/255.0 blue:250/255.0 alpha:1.0].CGColor;

        self.contentView.layer.backgroundColor = [UIColor colorWithRed:255/255.0 green:255/255.0 blue:255/255.0 alpha:1.0].CGColor;
        self.contentView.layer.cornerRadius = 12;
        self.contentView.layer.shadowColor = [UIColor colorWithRed:43/255.0 green:39/255.0 blue:58/255.0 alpha:0.02].CGColor;
        self.contentView.layer.shadowOffset = CGSizeMake(0,0);
        self.contentView.layer.shadowOpacity = 1;
        self.contentView.layer.shadowRadius = 4;
    });
}

- (void)setModel:(QYCLA_HomeCategoryModel *)model{
    
    self.roomNameLab.text = model.room_name;
    
    NSString *room_category = [model.room_category qyFunc_returnTypeWithCategoryType];

    self.qyParm_categoryLab.text  = room_category;
    self.qyParm_lockImageView.hidden = ![model.room_auth_flg isEqualToString:@"Y"];




    self.qyParm_roomNumLab.text = kstrForMat(@"房间号：", model.room_number);
    
    
    CGFloat left = kScaleWidth(8);
    [self.roomCoverImg qyFunc_setImageWithUrl:model.room_cover];

    
    if ([model.room_category isEqualToString:qyParm_MCORoomTagLive]) {
        self.qyParm_roomTypeLab.text = @"直播间";
    }else{
        self.qyParm_roomTypeLab.text = @"派对房间";
    }

    if (![self.user_id isEqualToString:[QYCLA_UserDefaults qyFunc_getUserModel].user_id]) {
        self.qyParm_outmgrBtn.hidden = true;
    }else{
        if ([model.user_role_flg isEqualToString:kHMD("admin")]) {

            self.qyParm_outmgrBtn.hidden = false;
        }else{
            self.qyParm_outmgrBtn.hidden = true;
        }
    }

    



}

- (void)layoutSubviews{
    [super layoutSubviews];
}


@end





@interface WHomePageRoomView()<UICollectionViewDelegate,UICollectionViewDataSource,UICollectionViewDelegateFlowLayout>

@property(nonatomic, strong) UICollectionView *collectionView;

@end

@implementation WHomePageRoomView

- (instancetype)init
{
    self = [super init];
    if (self) {
        [self setupUI];
    }
    return self;
}

- (void)setupUI {
    UILabel *lab = [UILabel new];
    lab.textColor  = kTitleColor222;
    lab.font = kGlobelMediumFont(14);
    [self addSubview:lab];
    
    lab.whc_LeftSpace(kScaleWidth(16)).whc_TopSpace(0);
    self.qyParm_titleLab = lab;
    
    UICollectionViewFlowLayout *layout = [[UICollectionViewFlowLayout alloc] init];
    layout.scrollDirection = UICollectionViewScrollDirectionHorizontal;
    layout.itemSize = CGSizeMake(kScaleWidth(285), kScaleWidth(84));
    layout.minimumInteritemSpacing = kScaleWidth(16);
    UICollectionView *collectionView = [[UICollectionView alloc] initWithFrame:CGRectMake(kMargin16, 0, kWidth - kMargin16, kHeight - kNavigationBarHeight) collectionViewLayout:layout];
    collectionView.dataSource = self;
    collectionView.delegate = self;
    collectionView.showsHorizontalScrollIndicator = NO;
    [collectionView registerClass:[WHomePageRoomCell class] forCellWithReuseIdentifier:kHMD("WHomePageRoomCell")];

    collectionView.backgroundColor = kWhiteColor;
    collectionView.contentInset = UIEdgeInsetsMake(0, kMargin16, 0, kMargin16);
    self.collectionView = collectionView;
    [self addSubview:collectionView];
    collectionView.whc_TopSpace(kScaleWidth(36)).whc_LeftSpace(0).whc_RightSpace(0).whc_Height(kScaleWidth(85));
}

- (NSInteger)numberOfSectionsInCollectionView:(UICollectionView *)collectionView {
    return 1 ;
}

- (NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section {
    return self.dataArr.count;
}

- (UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath {
    
    WHomePageRoomCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:kHMD("WHomePageRoomCell") forIndexPath:indexPath];

    cell.user_id = self.user_id;
    [cell setModel:self.dataArr[indexPath.row]];
    cell.qyParm_outmgrBtn.tag = indexPath.row;
    [cell.qyParm_outmgrBtn addTarget:self action:@selector(outMgrClick:) forControlEvents:UIControlEventTouchUpInside];
    return cell;
}

- (CGSize)collectionView:(UICollectionView *)collectionView layout:(UICollectionViewLayout *)collectionViewLayout sizeForItemAtIndexPath:(NSIndexPath *)indexPath{
    if (self.dataArr.count == 1) {
        return CGSizeMake(kScaleWidth(343), kScaleWidth(84));
    }
    return CGSizeMake(kScaleWidth(285), kScaleWidth(84));
}


- (void)setDataArr:(NSArray *)dataArr{
    _dataArr = dataArr;
    [self.collectionView reloadData];
}
- (void)collectionView:(UICollectionView *)collectionView didSelectItemAtIndexPath:(NSIndexPath *)indexPath{
    QYCLA_HomeCategoryModel *model = self.dataArr[indexPath.row];
    [QYCLA_BuriedPointTool insertPointRoomType:PointRoomPageEnter];
    [QYCLA_VoiceRoomTool qyFunc_userEnterRoomWithCurrentController:[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor] inviteUserId:@"" room_id:model.room_id room_password:@"" qySucHandler:^(id  _Nonnull responseObject) {



    }];
}

- (void)outMgrClick :(UIButton *)sender {
    QYCLA_HomeCategoryModel *model = self.dataArr[sender.tag];
    MJWeakSelf
    [QYCLA_YZEGlobalTool qyFunc_showTitle:@"" content:@"确定要退出管理吗？" leftTitle:@"取消" rightRititle:@"确定" rightAction:^{
        NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
        parameters[@"room_id"] = model.room_id;


        parameters[kHMD("to_user_id")] = [QYCLA_UserDefaults qyFunc_getUserModel].user_id;

        [QYCLA_CommonRequestManager qyFunc_cancelAdminWithParameters:parameters qySucHandler:^(id  _Nonnull responseObject) {
            NSMutableArray *arr = weakSelf.dataArr.mutableCopy;
            [arr removeObjectAtIndex:sender.tag];
            weakSelf.dataArr = arr;
            [weakSelf.collectionView reloadData];
        }];

    }];
}

@end






