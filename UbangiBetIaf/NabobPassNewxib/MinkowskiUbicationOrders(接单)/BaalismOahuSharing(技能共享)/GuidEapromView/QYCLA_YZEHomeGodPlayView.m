
#import "QYCLA_YZEHomeGodPlayView.h"
#import "WHC_AutoLayout.h"
#import "QYCLA_YZESkillSharingGroupCell.h"
#import "QYCLA_SkillSharingHomeModel.h"


@interface QYCLA_YZEHomeGodPlayView ()<UICollectionViewDelegate,UICollectionViewDataSource>
@property (nonatomic, strong) UIImageView *userImg1;
@property (nonatomic, strong) UIImageView *userImg2;

@property (nonatomic, strong) UICollectionView *qyParm_groupCollection;
@property (nonatomic, strong) NSArray *dataSourceArray;
@property (nonatomic, strong) YZESkillSharingHomeCategoryModel *qyParm_allModel;


@property (nonatomic, copy) NSString *qyParm_fast_order_room_id;

@property (copy,nonatomic)void(^qyParm_playBlock)(NSString *);
@property (copy,nonatomic)void(^qyParm_allBlock)(void);
@property (copy,nonatomic)void(^qyParm_detailBlock)(YZESkillSharingHomeCategoryModel *);
@end
@implementation QYCLA_YZEHomeGodPlayView
- (void)setBlock:(void (^)(NSString *))block qyParm_allBlock:(void (^)(void))qyParm_allBlock qyParm_detailBlock:(void (^)(YZESkillSharingHomeCategoryModel * _Nonnull))qyParm_detailBlock{
    self.qyParm_playBlock = block;
    self.qyParm_allBlock = qyParm_allBlock;
    self.qyParm_detailBlock = qyParm_detailBlock;
}
- (instancetype)init {
    if (self == [super init]) {
        self.frame = CGRectMake(0, 0, kWidth, kScaleWidth(370));
        [self setupUI];
    }
    return self;
}

- (void)setupUI {
    UILabel *lab = [UILabel new];
    lab.text = @"游戏开黑";
    lab.textColor = kTitleColor222;
    lab.font = kGlobelRegularFont(16);
    [self addSubview:lab];
    lab.whc_LeftSpace(kMargin16).whc_TopSpace(kMargin15);
    UIImageView *bgimg = [[UIImageView alloc]initWithImage:[QYCLA_Image qyFunc_imageNamed:kHMD("home_god_play_bg")]];

    [self addSubview:bgimg];
    bgimg.whc_Size(kScaleWidth(343), kScaleWidth(79)).whc_CenterX(0).whc_TopSpaceToView(8, lab);
    UIImageView *iconimg = [[UIImageView alloc]initWithImage:[QYCLA_Image qyFunc_imageNamed:kHMD("home_god_play_icon")]];

    [self addSubview:iconimg];
    iconimg.whc_Size(kScaleWidth(32), kScaleWidth(32)).whc_CenterYToView(0, bgimg).whc_LeftSpaceEqualViewOffset(bgimg, kMargin15);
    UIImageView *rightimg = [[UIImageView alloc]initWithImage:[QYCLA_Image qyFunc_imageNamed:kHMD("room_rook_top_img_right")]];

    [self addSubview:rightimg];
    rightimg.whc_Size(kScaleWidth(8), kScaleWidth(14)).whc_CenterYToView(0, bgimg).whc_RightSpaceEqualViewOffset(bgimg, kMargin15);

    UILabel *lab2 = [UILabel new];
    lab2.text = @"快速点单";
    lab2.textColor = [UIColor whiteColor];
    lab2.font = kGlobelRegularFont(16);
    [self addSubview:lab2];
    lab2.whc_CenterYToView(0, iconimg).whc_LeftSpaceToView(8, iconimg);
    
    
    UIImageView *user1 = [[UIImageView alloc]init];
    [self addSubview:user1];
    user1.whc_Size(kScaleWidth(28), kScaleWidth(28)).whc_CenterYToView(0, bgimg).whc_RightSpaceToView(8, rightimg);
    UIImageView *user2 = [[UIImageView alloc]init];
    [self addSubview:user2];
    user2.whc_SizeEqualView(user1).whc_CenterYToView(0, bgimg).whc_RightSpaceToView(3, user1);
    self.userImg1 = user1;
    self.userImg2 = user2;
    
    user1.layer.masksToBounds = true;
    user1.layer.borderColor = [UIColor whiteColor].CGColor;
    user1.layer.cornerRadius = kScaleWidth(14);
    user1.layer.borderWidth = 0.5;
    user2.layer.masksToBounds = true;
    user2.layer.borderColor = [UIColor whiteColor].CGColor;
    user2.layer.cornerRadius = kScaleWidth(14);
    user2.layer.borderWidth = 0.5;
    user2.hidden = true;
    user1.hidden = true;

    bgimg.userInteractionEnabled = true;
    [bgimg addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithActionBlock:^(id  _Nonnull sender) {
        if (self.qyParm_playBlock) {
            self.qyParm_playBlock(self.qyParm_fast_order_room_id);
        }
    }]];
    
    UILabel *blab = [UILabel new];
    blab.text = @"技能共享";
    blab.textColor = kTitleColor222;
    blab.font = kGlobelRegularFont(16);
    [self addSubview:blab];
    blab.whc_LeftSpace(kMargin16).whc_TopSpaceToView(kScaleWidth(15), bgimg);
    
    [self addSubview:self.qyParm_groupCollection];
    self.qyParm_groupCollection.whc_TopSpaceToView(8, blab).whc_LeftSpace(0).whc_RightSpace(0).whc_BottomSpace(0);
    
    [self qyFunc_getData];
}

- (void)setQyParm_technician_show_avatar:(NSString *)qyParm_technician_show_avatar{
    _qyParm_technician_show_avatar = qyParm_technician_show_avatar;
    if (qyParm_technician_show_avatar.isNotBlank) {
        NSArray *strArr = [qyParm_technician_show_avatar componentsSeparatedByString:@","];



        [self.userImg1 qyFunc_setImageWithUrl:strArr[0]];
        self.userImg1.hidden = false;
        if (strArr.count > 1) {
            self.userImg2.hidden = false;
            [self.userImg2 qyFunc_setImageWithUrl:strArr[0]];
            [self.userImg1 qyFunc_setImageWithUrl:strArr[1]];
        }
    }
    if (!self.qyParm_fast_order_room_id.isNotBlank) {
        [self qyFunc_getData];
    }
}

- (void)qyFunc_getData {
    kWeakObj(self);
    [[RequestManager shareInstance] qyFunc_requestWithPath:qyParm_MCOSKillHomeCategoryList pamameters:@{} qySucHandler:^(id  _Nonnull responseObject) {
        kStrongObj(self);
        NSDictionary *data = [responseObject valueForKey:@"d"];




        QYCLA_SkillSharingHomeModel *model = [QYCLA_SkillSharingHomeModel yy_modelWithJSON:[data yy_modelToJSONString]];
        NSMutableArray *mArr = [NSMutableArray arrayWithArray:model.list];
        self.qyParm_fast_order_room_id = model.fast_order_room_id;
        
        if (mArr.count > 7) {
            [mArr removeObjectsInRange:NSMakeRange(7, mArr.count - 7)];
        }
        [mArr addObject:self.qyParm_allModel];
        self.dataSourceArray = mArr;
        [self.qyParm_groupCollection reloadData];
        
    } qyFiaHandler:^(NSError * _Nonnull error) {
    }];
}




- (NSInteger)numberOfSectionsInCollectionView:(UICollectionView *)collectionView{
    return 1;
}
- (NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section{
    return self.dataSourceArray.count;;
}
- (UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath{
    QYCLA_YZESkillSharingGroupCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:resid1 forIndexPath:indexPath];


    YZESkillSharingHomeCategoryModel *model = self.dataSourceArray[indexPath.row];
    if ([model.skill_icon hasPrefix:kHMD("http")]) {


        [cell.icon qyFunc_setImageWithUrl:model.skill_icon];
    }else{
        [cell.icon setImage:[QYCLA_Image qyFunc_imageNamed:model.skill_icon]];
    }
    cell.qyParm_nameLab.text = model.skill_name;
    return cell;
}

- (void)collectionView:(UICollectionView *)collectionView didSelectItemAtIndexPath:(NSIndexPath *)indexPath{
    YZESkillSharingHomeCategoryModel *model = self.dataSourceArray[indexPath.row];
    if ([model.skill_id isEqualToString:@"0"]) {




        if (self.qyParm_allBlock) {
            self.qyParm_allBlock();
        }
    }else{
        if (self.qyParm_detailBlock) {
            self.qyParm_detailBlock(model);
        }
    }
}


- (UICollectionView *)qyParm_groupCollection{
    if (!_qyParm_groupCollection) {
        UICollectionViewFlowLayout *layout = [[UICollectionViewFlowLayout alloc]init];
        layout.minimumLineSpacing = 0;
        layout.minimumInteritemSpacing = 0;
        layout.sectionInset = UIEdgeInsetsMake(0, 0, 0, 0);
        
        float width = kWidth/4;
        
        layout.itemSize = CGSizeMake(width, 100);
        UICollectionView *collection = [[UICollectionView alloc]initWithFrame:CGRectMake(0, 0, kWidth, 100) collectionViewLayout:layout];
        collection.showsHorizontalScrollIndicator = NO;
        collection.backgroundColor = [UIColor whiteColor];
        collection.bounces = false;
        [collection registerNib:[UINib nibWithNibName:resid1 bundle:nil] forCellWithReuseIdentifier:resid1];


        collection.delegate = self;
        collection.dataSource = self;
        _qyParm_groupCollection = collection;
    }
    return _qyParm_groupCollection;
}

- (NSArray *)dataSourceArray{
    if (!_dataSourceArray) {
        _dataSourceArray = @[self.qyParm_allModel];
    }
    return _dataSourceArray;
}

- (YZESkillSharingHomeCategoryModel *)qyParm_allModel{
    if (!_qyParm_allModel) {
        YZESkillSharingHomeCategoryModel *model = [YZESkillSharingHomeCategoryModel new];
        model.skill_id = @"0";




        model.skill_name = @"更多";
        model.skill_icon = kHMD("skillsharing_home_all_category");

        _qyParm_allModel = model;
    }
    return _qyParm_allModel;
}
@end
