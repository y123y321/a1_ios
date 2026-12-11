
#import "QYCLA_YZESkillSharingAllCategoryController.h"
#import "QYCLA_YZESkillSharingGroupCell.h"
#import "QYCLA_SkillSharingHomeModel.h"
#import "QYCLA_YZESkillSharingCategoryListVC.h"
#import "UIViewController+Extension.h"



@interface QYCLA_YZESkillSharingAllCategoryController ()<UICollectionViewDelegate,UICollectionViewDataSource>
@property (nonatomic, strong) UICollectionView *qyParm_groupCollection;
@property (nonatomic, strong) UIView *qyParm_collectionFootView;
@property (nonatomic, strong) UILabel *qyParm_peopleNumLab;
@property (nonatomic, strong) YZESkillSharingAllCategoryModel *dataModel;


@property (nonatomic, assign) CGFloat qyParm_itemHeight;

@end

@implementation QYCLA_YZESkillSharingAllCategoryController

- (void)viewDidLoad {
    [super viewDidLoad];
    self.gk_navTitle = @"全部品类";
    [self setupView];
    
    [self qyFunc_getData];
        
}

- (void)setupView {
    [self.view addSubview:self.qyParm_groupCollection];
    
    kWeakObj(self);
    self.qyParm_groupCollection.mj_header = [QYCLA_YZERefreshGifHeader headerWithRefreshingBlock:^{
        kStrongObj(self);
        [self qyFunc_getData];
    }];
    
}




- (void)qyFunc_getData {
    kWeakObj(self);
    [[RequestManager shareInstance] qyFunc_requestWithPath:qyParm_MCOSKillEnter pamameters:@{@"category": @"default"} qySucHandler:^(id  _Nonnull responseObject) {



        kStrongObj(self);
        NSDictionary *data = [responseObject valueForKey:@"d"];




        self.dataModel = [YZESkillSharingAllCategoryModel yy_modelWithJSON:[data yy_modelToJSONString]];
        [self.qyParm_groupCollection reloadData];
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    } qyParm_endRefresh:^{
        [self.qyParm_groupCollection.mj_header endRefreshing];
    } showLoading:NO];
}


- (void)clickFast {
    if (self.dataModel!=nil && self.dataModel.fast_order_room_id.isNotBlank) {
        [self qyFunc_gotoTargetWithTargetType:YZEAppTargetRoom targetUrl:self.dataModel.fast_order_room_id targetID:@"" shareFlg:@"" webCategory:nil];




    }
}


- (CGSize)collectionView:(UICollectionView *)collectionView layout:(UICollectionViewLayout *)collectionViewLayout referenceSizeForHeaderInSection:(NSInteger)section {
    return CGSizeMake(kWidth, kScaleWidth(50));
}
- (UICollectionReusableView *)collectionView:(UICollectionView *)collectionView
           viewForSupplementaryElementOfKind:(NSString *)kind
                                 atIndexPath:(NSIndexPath *)indexPath {
    if ([kind isEqual:UICollectionElementKindSectionHeader]) {
        UICollectionReusableView *qyParm_headView = [collectionView dequeueReusableSupplementaryViewOfKind:kind withReuseIdentifier:kHMD("UICollectionReusableViewID") forIndexPath:indexPath];

        YZESkillSharingAllCategoryDetailModel *model = self.dataModel.list[indexPath.section];
        if ([qyParm_headView viewWithTag:111]==nil) {
            UILabel *lab = [[UILabel alloc] initWithFrame:CGRectMake(kScaleWidth(24), 0, qyParm_headView.width, qyParm_headView.height)];
            [lab setFont:kGlobelMediumFont(18)];
            [lab setTextColor:kTitleColor222];
            [lab setTag:111];
            [qyParm_headView addSubview:lab];
        }
        UILabel *lb = [qyParm_headView viewWithTag:111];
        [lb setText:model.name];
        return qyParm_headView;
    }
    return nil;
}


- (NSInteger)numberOfSectionsInCollectionView:(UICollectionView *)collectionView{
    return self.dataModel.list.count;
}
- (NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section{
    YZESkillSharingAllCategoryDetailModel *model = self.dataModel.list[section];
    return model.detail.count;
}
- (UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath{
    QYCLA_YZESkillSharingGroupCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:resid1 forIndexPath:indexPath];


    
    YZESkillSharingAllCategoryDetailModel *lmodel = self.dataModel.list[indexPath.section];
    YZESkillSharingHomeCategoryModel *model = lmodel.detail[indexPath.row];
    if ([model.skill_icon hasPrefix:kHMD("http")]) {


        [cell.icon qyFunc_setImageWithUrl:model.skill_icon];
    }else{
        [cell.icon setImage:[QYCLA_Image qyFunc_imageNamed:model.skill_icon]];
    }
    cell.qyParm_nameLab.text = model.skill_name;
    return cell;
    
}

- (void)collectionView:(UICollectionView *)collectionView didSelectItemAtIndexPath:(NSIndexPath *)indexPath{
    YZESkillSharingAllCategoryDetailModel *lmodel = self.dataModel.list[indexPath.section];
    YZESkillSharingHomeCategoryModel *model = lmodel.detail[indexPath.row];
    QYCLA_YZESkillSharingCategoryListVC *vc = [QYCLA_YZESkillSharingCategoryListVC new];
    vc.qyParm_skill_id = model.skill_id;
    vc.titleName = model.skill_name;
    [self.navigationController pushViewController:vc animated:true];
}

- (UICollectionView *)qyParm_groupCollection{
    if (!_qyParm_groupCollection) {
        UICollectionViewFlowLayout *layout = [[UICollectionViewFlowLayout alloc]init];
        layout.minimumLineSpacing = 0;
        layout.minimumInteritemSpacing = 0;
        layout.sectionInset = UIEdgeInsetsMake(0, 0, 0, 0);
        layout.itemSize = CGSizeMake(kWidth/4.0, self.qyParm_itemHeight);
        UICollectionView *collection = [[UICollectionView alloc]initWithFrame:CGRectMake(0, kNavigationBarHeight, kWidth, kHeight -kNavigationBarHeight ) collectionViewLayout:layout];
        collection.showsHorizontalScrollIndicator = NO;
        collection.showsVerticalScrollIndicator = NO;
        collection.backgroundColor = [UIColor whiteColor];
        [collection registerNib:[UINib nibWithNibName:resid1 bundle:nil] forCellWithReuseIdentifier:resid1];


        [collection registerClass:[UICollectionReusableView class] forSupplementaryViewOfKind:UICollectionElementKindSectionHeader withReuseIdentifier:kHMD("UICollectionReusableViewID")];

        collection.delegate = self;
        collection.dataSource = self;
        
        
        _qyParm_groupCollection = collection;
    }
    return _qyParm_groupCollection;
}

- (UIView *)qyParm_collectionFootView{
    if (!_qyParm_collectionFootView) {
        UIView *qyParm_footView = [[UIView alloc]initWithFrame:CGRectMake(0, -kScaleWidth(84), kWidth, kScaleWidth(84))];
        [qyParm_footView setBackgroundColor:kBackgroundColor];
        UIView *qyParm_bgView = [[UIView alloc] initWithFrame:CGRectMake(kScaleWidth(10), kScaleWidth(8), kWidth - kScaleWidth(20), kScaleWidth(84 -16))];
        [qyParm_bgView setBackgroundColor:[UIColor whiteColor]];
        qyParm_bgView.layer.cornerRadius = 10;
        [qyParm_footView addSubview:qyParm_bgView];
        CGFloat centerY = kScaleWidth(84 -16)/2;
        UIImageView *qyParm_img = [[UIImageView alloc]initWithImage:[QYCLA_Image qyFunc_imageNamed:kHMD("skillsharing_home_fast")]];

        [qyParm_img setFrame:CGRectMake(kScaleWidth(15.5), centerY - kScaleWidth(11), kScaleWidth(16.5), kScaleWidth(22))];
        UILabel *qyParm_nameLab = [[UILabel alloc]initWithFrame:CGRectMake(kScaleWidth(42.5), centerY - kScaleWidth(8.75), kScaleWidth(80), kScaleWidth(17.5))];
        [qyParm_nameLab setText:@"闪电下单"];
        [qyParm_nameLab setFont:kGlobelMediumFont(18)];
        
        UIImageView *img2 = [[UIImageView alloc]initWithImage:[QYCLA_Image qyFunc_imageNamed:kHMD("skillsharing_home_fast_right")]];

        CGFloat img2X = qyParm_bgView.width - kScaleWidth(15.5) - kScaleWidth(7.5);
        [img2 setFrame:CGRectMake(img2X, centerY - kScaleWidth(6.75), kScaleWidth(7.5), kScaleWidth(13.5))];
        [qyParm_bgView addSubview:qyParm_img];
        [qyParm_bgView addSubview:img2];
        [qyParm_bgView addSubview:qyParm_nameLab];
        CGFloat labX = CGRectGetMaxX(qyParm_nameLab.frame)+5;
        UILabel *qyParm_numLab = [[UILabel alloc]initWithFrame:CGRectMake(labX, centerY - kScaleWidth(8.75), img2X - kScaleWidth(16.5) -labX, kScaleWidth(17.5))];
        [qyParm_numLab setTextColor:kTitleColor999];
        [qyParm_numLab setFont:kGlobelRegularFont(14)];
        qyParm_numLab.textAlignment = NSTextAlignmentRight;
        [qyParm_numLab setText:@"当前0人在线"];
        
        [qyParm_bgView addSubview:qyParm_numLab];
        _qyParm_peopleNumLab = qyParm_numLab;
        _qyParm_collectionFootView = qyParm_footView;
        
        [_qyParm_collectionFootView addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(clickFast)]];
    }
    return _qyParm_collectionFootView;
}

- (CGFloat)qyParm_itemHeight{
    if (!_qyParm_itemHeight) {
        _qyParm_itemHeight = 100;
    }
    return _qyParm_itemHeight;
}






@end
