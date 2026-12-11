
#import "QYCLA_WHPBtwAddVC.h"
#import "WHC_AutoLayout.h"
#import "QYCLA_WHPBtwMgrModel.h"
#import "QYCLA_WHPBtwAddDetailVC.h"


@interface QYCLA_WHPBtwAddVC ()<UICollectionViewDelegate,UICollectionViewDataSource>
@property(nonatomic, strong) UICollectionView *collectionView;
@property(nonatomic, strong) NSArray *dataArr;

@end

@implementation QYCLA_WHPBtwAddVC

- (void)viewDidLoad {
    [super viewDidLoad];

    UIView *navbg = [[UIView alloc] init];
    navbg.backgroundColor = kWhiteColor;
    navbg.frame = CGRectMake(0, -44, kWidth, 44);
    [self.view addSubview:navbg];
    
    self.view.backgroundColor = kWhiteColor;
    self.gk_navTitle = @"选择你要结成的关系";
    self.gk_navBackgroundColor = [UIColor clearColor];

//    UIBarButtonItem *recordItem = [UIBarButtonItem qyFunc_itemWithTarget:self action:@selector(qyFunc_exchangeRecord) image:kHMD("home_right_wenhao_black")];
//    self.gk_navRightBarButtonItem = recordItem;

    [self setupUI];
    [self getData];
    
    if (self.navigationController.topViewController == self) {
        UIBarButtonItem *backItem = [UIBarButtonItem qyFunc_itemWithTarget:self action:@selector(back) resourceImage:[UIImage backNavBlackStr]];;
        self.gk_navLeftBarButtonItem = backItem;
    }
}

- (void)qyFunc_exchangeRecord {
    [KBtwTool pushRule];
}

- (void)back {
    [self dismissViewControllerAnimated:true completion:nil];
}


- (void)setupUI {
    
    UICollectionViewFlowLayout *layout = [[UICollectionViewFlowLayout alloc] init];
    layout.scrollDirection = UICollectionViewScrollDirectionVertical;
    layout.itemSize = CGSizeMake(kScaleWidth(172), kScaleWidth(90+32));
    layout.minimumInteritemSpacing = 0;
    layout.minimumLineSpacing = 0;
    UICollectionView *collectionView = [[UICollectionView alloc] initWithFrame:CGRectMake(0, 0, kWidth , kHeight - kNoStatusNavigationBarHeight) collectionViewLayout:layout];
    collectionView.dataSource = self;
    collectionView.delegate = self;
    collectionView.showsHorizontalScrollIndicator = NO;
    [collectionView registerClass:[UICollectionViewCell class] forCellWithReuseIdentifier:kHMD("WHomePageSkillCell")];
    collectionView.backgroundColor = [UIColor clearColor];
    collectionView.contentInset = UIEdgeInsetsMake(0, kScaleWidth(12), kScaleWidth(10), kScaleWidth(12));
    self.collectionView = collectionView;
    [self.view addSubview:collectionView];
    collectionView.whc_TopSpace(kScaleWidth(6) + kNoStatusNavigationBarHeight).whc_LeftSpace(0).whc_RightSpace(0).whc_BottomSpace(0);

}

- (void)getData {
    [QYCLA_CommonRequestManager qyFunc_btwGetAllIntWithParameters:@{kHMD("to_user_id"):self.user.user_id} qySucHandler:^(id  _Nonnull responseObject) {

        if (!responseObject[@"list"]) {

            return;
        }
        NSArray *arr = [NSArray yy_modelArrayWithClass:[QYCLA_WHPBtwCategoryModel class] json:[responseObject[@"list"] yy_modelToJSONString]];

        self.dataArr = arr;
        [self.collectionView reloadData];
    }];
}

- (NSInteger)numberOfSectionsInCollectionView:(UICollectionView *)collectionView {
    return 1 ;
}

- (NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section {
    return self.dataArr.count;
}

- (UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath {

    UICollectionViewCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:kHMD("WHomePageSkillCell") forIndexPath:indexPath];
    
    if (![cell.contentView viewWithTag: 8888]) {
        UIImageView *img = [UIImageView new];
        img.tag = 8888;
        [cell.contentView addSubview:img];
        img.whc_Size(kScaleWidth(172), kScaleWidth(90)).whc_Center(0, 0);
    }
    QYCLA_WHPBtwCategoryModel *model = self.dataArr[indexPath.row];
    UIImageView *img2 = [cell.contentView viewWithTag:8888];
    
    [img2 qyFunc_setImageWithUrl:model.intimacy_category_icon_1];
    if (model.error_msg.isNotBlank) {
        img2.alpha = 0.5;
    }else{
        img2.alpha = 1;
    }

    return cell;
}



- (void)collectionView:(UICollectionView *)collectionView didSelectItemAtIndexPath:(NSIndexPath *)indexPath{
    QYCLA_WHPBtwCategoryModel *model = self.dataArr[indexPath.row];

    if (model.error_msg.isNotBlank) {
        [Toast showTipsViewWithString:model.error_msg];
        return;
    }
    QYCLA_WHPBtwAddDetailVC *vc = [QYCLA_WHPBtwAddDetailVC new];
    vc.cateModel = model;
    vc.user = self.user;
    [self.navigationController pushViewController:vc animated:true];
}


- (CGFloat)qyFunc_getHeight{
    return kScaleWidth(445 + 15)- kNoStatusNavigationBarHeight  + MIN(kSafeAreaBottomHeight, 10);
}

@end
