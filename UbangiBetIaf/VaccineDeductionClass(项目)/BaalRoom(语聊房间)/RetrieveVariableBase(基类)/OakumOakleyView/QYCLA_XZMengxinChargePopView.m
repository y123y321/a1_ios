
#import "QYCLA_XZMengxinChargePopView.h"
#import "QYCLA_WebBaseController.h"
#import "LEEAlert.h"
#import "QYCLA_RechargeSucessCell.h"
#import "WHC_AutoLayout.h"
#import <JXCategoryView.h>


@interface QYCLA_RechargeRewardDetailModel :NSObject
@property (nonatomic , assign) NSInteger              reward_number;
@property (nonatomic , copy) NSString              * reward_logo;
@property (nonatomic , assign) NSInteger              reward_id;
@property (nonatomic , copy) NSString              * reward_type;
@property (nonatomic , copy) NSString              * reward_name;

@end
@interface QYCLA_RechargeRewardModel :NSObject
@property (nonatomic , assign) NSInteger              money;
@property (nonatomic , copy) NSString              * title;
@property (nonatomic , copy) NSArray<QYCLA_RechargeRewardDetailModel *>              * reward;

@end
@implementation QYCLA_RechargeRewardModel
+ (NSDictionary *)modelContainerPropertyGenericClass {
    return @{@"reward":[QYCLA_RechargeRewardDetailModel class]};
}
@end
@implementation QYCLA_RechargeRewardDetailModel

@end

@interface QYCLA_XZMengxinChargePopView ()<UITableViewDelegate, UITableViewDataSource,JXCategoryViewDelegate,UICollectionViewDelegate,UICollectionViewDataSource,UICollectionViewDelegateFlowLayout>

@property (nonatomic, strong) JXCategoryTitleView *qyParm_myCateView;
//@property (nonatomic, strong) JXCategoryListContainerView *qyParm_listContainerView;

@property(nonatomic, strong) UICollectionView *collectionView;
@property(nonatomic, strong) NSArray *dataArray;

@property(nonatomic, strong) QYCLA_RechargeRewardModel *selectModel;

@end


@implementation QYCLA_XZMengxinChargePopView

- (instancetype)initWithFrame:(CGRect)frame {
    if (self == [super initWithFrame:frame]) {
        [self initUI];
        
        [self getData];
    }
    return self;
}

- (void)getData {
    MJWeakSelf
    [[RequestManager shareInstance]qyFunc_requestWithPath:@"user/recharge/deviceFirstRechargeReward" pamameters:@{} qySucHandler:^(id  _Nonnull responseObject) {
        NSArray *arr = [NSArray yy_modelArrayWithClass:[QYCLA_RechargeRewardModel class] json:responseObject[@"d"][@"device_first_recharge_reward"]];
        if (arr.count == 0) {
            return;
        }
        weakSelf.dataArray = arr;
        
        NSMutableArray *arrrrr = @[].mutableCopy;
        for (QYCLA_RechargeRewardModel *model in arr) {
            [arrrrr addObject:[NSString stringWithFormat:@"%@\n%@元",model.title,@(model.money).stringValue]];
        }
        weakSelf.qyParm_myCateView.titles = arrrrr;
        [weakSelf.qyParm_myCateView reloadData];
        weakSelf.selectModel = weakSelf.dataArray.firstObject;
        [weakSelf.collectionView reloadData];
    } qyFiaHandler:^(NSError * _Nonnull error) {
    } showLoading:true];
}

- (void)initUI {
    
    self.backgroundColor = [UIColor clearColor];
    
    UIImageView *img = [[UIImageView alloc]initWithImage:[UIImage imageWithGradualChangingColor:^(QQGradualChangingColor *graColor) {
        graColor.fromColor = kColor(0xFF6646);
        graColor.toColor = kColor(0xFF5237);
        graColor.type = QQGradualChangeTypeUpToDown;
    } size:CGSizeMake(kScaleWidth(315), kScaleWidth(305)) cornerRadius:QQRadiusMakeSame(kScaleWidth(15))]];
    [self addSubview:img];
    img.whc_CenterX(0).whc_BottomSpace(0);
    
    UIImageView *headImg = [UIImageView qyFunc_markImageByName:kHMD("recharge_head0")];

    [self addSubview:headImg];
    headImg.whc_CenterX(0).whc_TopSpaceEqualViewOffset(img, -kScaleWidth(70)).whc_Size(kScaleWidth(273), kScaleWidth(108));
    UIButton *but = [UIButton new];
    [but setImage:kIMAGEMake(kHMD("recharge_close")) forState:UIControlStateNormal];

    [self addSubview:but];
    but.whc_RightSpaceEqualView(img).whc_BottomSpaceToView(0, headImg).whc_Size(kScaleWidth(24), kScaleWidth(24));
    [but addBlockForControlEvents:UIControlEventTouchUpInside block:^(id  _Nonnull sender) {
        [LEEAlert closeWithCompletionBlock:^{
        }];
    }];
    
    UIView *botnmVIew=  [UIView new];
    botnmVIew.layer.masksToBounds = true;
    botnmVIew.layer.cornerRadius = kScaleWidth(12);
    [self addSubview:botnmVIew];
    
    botnmVIew.whc_TopSpaceToView(20, headImg).whc_Size(kScaleWidth(298), kScaleWidth(170)).whc_CenterX(0);
    
    [botnmVIew addSubview:self.qyParm_myCateView];
    self.qyParm_myCateView.whc_TopSpace(0).whc_LeftSpace(0).whc_RightSpace(0).whc_Height(kScaleWidth(49));
    
    
    UICollectionViewFlowLayout *layout = [[UICollectionViewFlowLayout alloc]init];
    layout.minimumLineSpacing = 0;
    layout.minimumInteritemSpacing = 0;
    layout.sectionInset = UIEdgeInsetsMake(0, 0, 0, 0);
    float width = kScaleWidth(298/4);
    layout.itemSize = CGSizeMake(width, kScaleWidth(118));
    UICollectionView *collectionView = [[UICollectionView alloc]initWithFrame:CGRectZero collectionViewLayout:layout];;
    collectionView.showsVerticalScrollIndicator = false;
    collectionView.showsHorizontalScrollIndicator = false;
    collectionView.delegate = self;
    collectionView.dataSource = self;
    collectionView.backgroundColor = kColor(0xFFFAF0);
    
    [collectionView registerClass:[UICollectionViewCell class] forCellWithReuseIdentifier:@"cell1"];
    
    
    self.collectionView = collectionView;
    [botnmVIew addSubview:collectionView];
    collectionView.whc_LeftSpace(0).whc_RightSpace(0).whc_BottomSpace(0).whc_TopSpaceToView(-5, self.qyParm_myCateView);
    
    
    
//    UITableView *table = [UITableView new];
//    [table registerClass:[UITableViewCell class] forCellReuseIdentifier:kHMD("cell")];
//
//    table.separatorStyle = UITableViewCellSeparatorStyleNone;
//    table.delegate = self;
//    table.dataSource = self;
//    table.showsVerticalScrollIndicator = false;
//    [self addSubview:table];
//    kCornerViewBorderRadius(table, 20, 0, [UIColor clearColor]);
//    table.backgroundColor = kColor(0xFFE1DD);
//
//    table.whc_TopSpaceToView(20, headImg).whc_CenterX(0).whc_Size(kScaleWidth(300), kScaleWidth(320));
    
    
    MJWeakSelf;
    UIButton *gotoBtn = [[UIButton alloc] init];
    [gotoBtn setBackgroundImage:[QYCLA_Image qyFunc_imageNamed:kHMD("recharge_left")] forState:(UIControlStateNormal)];

    [gotoBtn addBlockForControlEvents:(UIControlEventTouchUpInside) block:^(id  _Nonnull sender) {

        if (weakSelf.qyParm_pushWebAction) {
            weakSelf.qyParm_pushWebAction();
        } else {
            QYCLA_WebBaseController *vc = [[QYCLA_WebBaseController alloc] init];
            vc.url = [QYCLA_UserDefaults qyFunc_getUserModel].first_recharge_reward_href;
            [[QYCLA_YZEGlobalTool qyFunc_getCurrentDisplayController].navigationController pushViewController:vc animated:YES];

            [LEEAlert closeWithCompletionBlock:nil];
        }
    }];
    [self addSubview:gotoBtn];

    UIButton *cannleBtn = [[UIButton alloc] init];
    [cannleBtn setImage:kIMAGEMake(kHMD("recharge_right")) forState:UIControlStateNormal];

    [cannleBtn addBlockForControlEvents:(UIControlEventTouchUpInside) block:^(id  _Nonnull sender) {
        [LEEAlert closeWithCompletionBlock:^{
            QYCLA_WebBaseController *vc = [[QYCLA_WebBaseController alloc] init];
            vc.url = [QYCLA_UserDefaults qyFunc_getUserModel].device_first_recharge_url;
            [[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor].navigationController pushViewController:vc animated:YES];
        }];
     }];
    [self addSubview:cannleBtn];

    gotoBtn.whc_TopSpaceToView(kScaleWidth(10), botnmVIew).whc_LeftSpace(5).whc_Size(kScaleWidth(188), kScaleWidth(65));
    cannleBtn.whc_TopSpaceEqualView(gotoBtn).whc_LeftSpaceToView(0, gotoBtn).whc_Size(kScaleWidth(120), kScaleWidth(65));
    
    
}



- (void)categoryView:(JXCategoryBaseView *)categoryView didSelectedItemAtIndex:(NSInteger)index{
    self.selectModel = self.dataArray[index];
    [self.collectionView reloadData];
}


- (JXCategoryTitleView *)qyParm_myCateView{
    if (!_qyParm_myCateView) {

        JXCategoryTitleView *qyParm_categoryView = [[JXCategoryTitleView alloc] init];
        qyParm_categoryView.backgroundColor = kColor(0xFF836B);
        
        qyParm_categoryView.titles = @[];
//        qyParm_categoryView.imageNames = @[kHMD("miing_jop_ct1"),kHMD("miing_jop_ct2")];
//        qyParm_categoryView.selectedImageNames = @[kHMD("miing_jop_ct1_s"),kHMD("miing_jop_ct2_s")];
        qyParm_categoryView.collectionView.bounces = false;
        qyParm_categoryView.delegate = self;
        qyParm_categoryView.cellSpacing = 0;
//        qyParm_categoryView.averageCellSpacingEnabled = false;
        qyParm_categoryView.cellWidth = kScaleWidth(100);
        
        qyParm_categoryView.titleSelectedFont = kGlobelSemiboldFont(13);
        qyParm_categoryView.titleFont = kGlobelRegularFont(13);
        qyParm_categoryView.titleColor = kWhiteColor;
        qyParm_categoryView.titleSelectedColor = kTitleColor222;
        qyParm_categoryView.titleNumberOfLines = 2;
        
        JXCategoryIndicatorImageView *backgroundView = [[JXCategoryIndicatorImageView alloc] init];
        backgroundView.indicatorImageViewSize = CGSizeMake(kScaleWidth(100), kScaleWidth(49));
        backgroundView.indicatorImageView.image = [UIImage imageWithQQCorner:^(QQCorner *corner) {
            corner.fillColor = kRGBColor(0xFFFAF0, 1);
            corner.radius = QQRadiusMake(12, 12, 0, 0);
        } size:backgroundView.indicatorImageViewSize];
        qyParm_categoryView.indicators = @[backgroundView];

        
        _qyParm_myCateView = qyParm_categoryView;
    }
    return _qyParm_myCateView;
}


- (NSInteger)numberOfSectionsInCollectionView:(UICollectionView *)collectionView {
    return 1;
}

- (NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section {
    if (self.selectModel) {
        return self.selectModel.reward.count;
    }
    return 0;
}

- (UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath {
    
    UICollectionViewCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:@"cell1" forIndexPath:indexPath];
    cell.contentView.backgroundColor = [UIColor clearColor];
    if (![cell.contentView viewWithTag:888]) {
        UIImageView *bgImgicon = [UIImageView new];
        bgImgicon.tag = 889;
        [cell.contentView addSubview:bgImgicon];
        
        
        UILabel *titlAB = [UILabel newLabByColor:kTitleColor222 font:kGlobelRegularFont(12)];
        titlAB.tag = 888;
        [cell.contentView addSubview:titlAB];
        
        UIImageView *bgimgbot = [[UIImageView alloc]initWithImage:[UIImage imageWithQQCorner:^(QQCorner *corner) {
            corner.fillColor = kColor(0xFFF36A);
            corner.radius = QQRadiusMake(kScaleWidth(6), 0, 0, kScaleWidth(6));
        } size:CGSizeMake(kScaleWidth(34), kScaleWidth(14))]];
        [cell.contentView addSubview:bgimgbot];
        
        UILabel *dayLab = [UILabel newLabByColor:kColor(0xC00A27) font:kGlobelRegularFont(10)];
        dayLab.tag = 890;
        [cell.contentView addSubview:dayLab];

        bgImgicon.whc_SizeWH(kScaleWidth(62)).whc_TopSpace(kScaleWidth(13)).whc_CenterX(0);
        titlAB.whc_BottomSpace(0).whc_TopSpaceToView(0, bgImgicon).whc_CenterX(0);
        bgimgbot.whc_RightSpaceEqualView(bgImgicon).whc_BottomSpaceEqualView(bgImgicon);
        dayLab.whc_CenterToView(CGPointZero, bgimgbot);
    }
    
    QYCLA_RechargeRewardDetailModel *model = self.selectModel.reward[indexPath.row];
    UILabel *titlAB = [cell.contentView viewWithTag:888];
    UIImageView *giftimg = [cell.contentView viewWithTag:889];
    UILabel *titlAB222 = [cell.contentView viewWithTag:890];

    titlAB.text = model.reward_name;
    [giftimg qyFunc_setImageWithUrl:model.reward_logo];
    
    if ([model.reward_type isEqualToString:@"ornament"]) {
        titlAB222.text = kstrForMat(@(model.reward_number).stringValue, @"天");
    }else{
        titlAB222.text = kstrForMat(@(model.reward_number).stringValue, @"次");
    }
    return cell;
}


- (CGSize)collectionView:(UICollectionView *)collectionView layout:(UICollectionViewLayout *)collectionViewLayout sizeForItemAtIndexPath:(NSIndexPath *)indexPath{
    float width = kScaleWidth(298/4);
    if (self.selectModel.reward.count < 4) {
        width = kScaleWidth(298/3);
    }
    return CGSizeMake(width, kScaleWidth(118));
}



//- (NSInteger)numberOfSectionsInTableView:(UITableView *)tableView {
//    return 1;
//}
//
//- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
//    return 3;
//}
//
//- (CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath {
//    return kScaleWidth(145);
//}
//
//- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
//    static NSString *identifier = @"cell";
//    UITableViewCell *cell = [tableView dequeueReusableCellWithIdentifier:identifier];
//    cell.selectionStyle = UITableViewCellSelectionStyleNone;
//    if (!cell) {
//        cell = [[UITableViewCell alloc] initWithStyle:UITableViewCellStyleDefault reuseIdentifier:identifier];
//    }
//    cell.contentView.backgroundColor = [UIColor clearColor];
//    cell.backgroundColor = [UIColor clearColor];
//    if (![cell.contentView viewWithTag:888]) {
//        UIImageView *headImg = [UIImageView qyFunc_markImageByName:kstrForMat(kHMD("recharge_head"), @(indexPath.row+1).stringValue)];
//
//        headImg.tag = 888;
//        [cell.contentView addSubview:headImg];
//        headImg.whc_Size(kScaleWidth(280), kScaleWidth(135)).whc_CenterX(0).whc_TopSpace(kScaleWidth(10));
//    }else{
//        UIImageView *img = [cell.contentView viewWithTag:888];
//        img.image = kIMAGEMake(kstrForMat(kHMD("recharge_head"), @(indexPath.row+1).stringValue));
//
//    }
//    return cell;
//}
//
//- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
//
//}


@end




