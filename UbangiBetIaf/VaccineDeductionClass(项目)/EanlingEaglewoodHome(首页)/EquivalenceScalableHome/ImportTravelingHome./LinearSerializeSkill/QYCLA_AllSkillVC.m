
#import "QYCLA_AllSkillVC.h"
#import "WHC_AutoLayout.h"
#import "QYCLA_CompanyCategoryCell.h"
#import "WSkillHomeModel.h"
#import "WPushTransition.h"
#import "QYCLA_SkillDetailSubVC.h"

#import "QYCLA_SkillUploadVC.h"
#import "QYCLA_XZSkillCerMainVC.h"
#import "QYCLA_SkillModel.h"
#import "QYCLA_SkillClassifyMainVC.h"

#import "QYCLA_NewSkillReqVC.h"


@interface QYCLA_AllSkillVC ()<UICollectionViewDelegate,UICollectionViewDataSource,UINavigationControllerDelegate>
@property (nonatomic, strong) NSArray *qyParm_categoryDataSourceArray;



@property (copy, nonatomic) NSString *qyParm_question_url;

@property (strong, nonatomic) WSkillHomeCategoryModel *qyParm_seletedModel;

@property(nonatomic, assign) CGFloat heig;
@end

@implementation QYCLA_AllSkillVC

- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = kLineColor;
    [self.view addSubview:self.collectionView];
    
//    if (self.haveUrl.isNotBlank) {
//        self.heig = 113;
//    }else{
        self.heig = 80;
//    }
    
    if (self.titleName){
        self.gk_navTitle = self.titleName;
    }else{
        self.gk_navTitle = @"技能管理";
    }
    if (self.qyParm_isCer.isNotBlank && !self.qyParm_isFullScreen) {
        [self.collectionView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.equalTo(self.view).offset(kNavigationBarHeight);
            make.left.right.bottom.equalTo(self.view);
        }];
    } else {
      
        self.collectionView.whc_TopSpace(kMargin16 + kNavigationBarHeight).whc_LeftSpace(kMargin16).whc_RightSpace(kMargin16).whc_Height(kScaleWidth(400));
    }
    
    
    self.collectionView.backgroundColor = kWhiteColor;
    
    kCornerViewBorderRadius(self.collectionView, kScaleWidth(12), 0, [UIColor clearColor]);
    
    MJWeakSelf;
    [QYCLA_MGJRouter registerURLPattern:kHMD("xz_/tjWeb") toHandler:^(NSDictionary *routerParameters) {


        if (!weakSelf.qyParm_seletedModel) return;
        weakSelf.qyParm_question_url = nil;
        QYCLA_SkillUploadVC *vc = [[QYCLA_SkillUploadVC alloc] init];
        vc.model = weakSelf.qyParm_seletedModel;
        [[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor].navigationController pushViewController:vc animated:true];
    }];
    
    [self qyFunc_getData];

}

- (void)qyFunc_getData {
    kWeakObj(self);
    
    NSMutableDictionary *qyParm_dict = @{}.mutableCopy;
    
    if (self.haveUrl.isNotBlank) {
        qyParm_dict[@"page"] = @"1";
        qyParm_dict[@"pageSize"] = @"100";
        
    } else {
        qyParm_dict[@"category"] = self.qyParm_isCer.isNotBlank ? self.qyParm_isCer : @"default";
        
    }
    
    NSString *url = self.haveUrl.isNotBlank ? self.haveUrl : qyParm_MCOTechnicianSkillAll;
    if (self.qyParm_isCer.isNotBlank || self.haveUrl.isNotBlank) {
        qyParm_dict[@"heartbeat_signal"] = @"Y";
    }
    NSLog(@"%@",qyParm_dict);
    
    [[RequestManager shareInstance]qyFunc_requestWithPath:url pamameters:qyParm_dict qySucHandler:^(id  _Nonnull responseObject) {

        kStrongObj(self);
        NSDictionary *d = [responseObject valueForKey:@"d"];

        if (self.backData) {
            self.backData(d);
        }

        self.qyParm_question_url = d[kHMD("question_url")];

        NSArray *arr = [NSArray yy_modelArrayWithClass:[WSkillHomeCategoryModel class] json:[[d valueForKey:@"list"] yy_modelToJSONString]];

        self.qyParm_categoryDataSourceArray = [NSArray arrayWithArray:arr];
        [self.collectionView reloadData];
        CGFloat ros = ceil(arr.count /2.0);
        CGFloat height = kScaleWidth(self.heig*ros)+kScaleWidth(16*(ros+1));
        
        
        CGFloat max = self.haveUrl.isNotBlank ? kScaleWidth(85) : 0;
        if (self.qyParm_isCer.isNotBlank && !self.qyParm_isFullScreen) {
        }else{
            max += kScaleWidth(90);
        }
        if (self.qyParm_isFullScreen) self.collectionView.whc_Height(MIN(height, kHeight-kNavigationBarHeight - kMargin16*2 - max));
    } qyFiaHandler:^(NSError * _Nonnull error) {
    }];
}


- (NSInteger)numberOfSectionsInCollectionView:(UICollectionView *)collectionView {
    return 1;
}

- (NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section {
    return self.qyParm_categoryDataSourceArray.count;
}

- (UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath {
    
    QYCLA_CompanyCategoryCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:kHMD("WQWCompanyCategoryCell") forIndexPath:indexPath];

    WSkillHomeCategoryModel *model = self.qyParm_categoryDataSourceArray[indexPath.row];
    [cell setModel2:model :true];
//    if (self.haveUrl.isNotBlank) {
//        cell.contentView.layer.borderWidth = 1;
//        cell.contentView.layer.borderColor = [UIColor colorWithRed:244/255.0 green:245/255.0 blue:250/255.0 alpha:1.0].CGColor;
//        cell.contentView.layer.masksToBounds = true;
//        cell.contentView.layer.cornerRadius = kScaleWidth(12);
//        cell.qyParm_bgImg.whc_ClearLayoutAttr();
//        cell.qyParm_bgImg.whc_TopSpace(0).whc_LeftSpace(0).whc_RightSpace(0).whc_Height(kScaleWidth(80));
//
//        cell.botView.hidden = false;
//        UISwitch *swttic = cell.botView.subviews[1];
//        swttic.tag = indexPath.row;
//        swttic.on = [model.technician_open_flg isEqualToString:@"Y"];
//
//        [swttic addTarget:self action:@selector(switchAction:) forControlEvents:UIControlEventValueChanged];
//    }
    return cell;
}

- (void)switchAction:(UISwitch *)sender {
    WSkillHomeCategoryModel *model = self.qyParm_categoryDataSourceArray[sender.tag];
    MJWeakSelf
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("technician/user/changeOpenTechnician") pamameters:@{kHMD("technician_id") : model.technician_id} qySucHandler:^(id  _Nonnull responseObject) {
        
        NSDictionary *data = [responseObject valueForKey:@"d"];

        model.technician_open_flg = data[kHMD("technician_open_flg")];
        [weakSelf.collectionView reloadItemsAtIndexPaths:@[[NSIndexPath indexPathForRow:sender.tag inSection:0]]];
    } qyFiaHandler:^(NSError * _Nonnull error) {
    } qyParm_endRefresh:^{
    } showLoading:YES];
}

- (void)collectionView:(UICollectionView *)collectionView didSelectItemAtIndexPath:(NSIndexPath *)indexPath{
    
    _qyParm_seletedModel = self.qyParm_categoryDataSourceArray[indexPath.row];
    
    if (self.clickCellBlock) {
        self.clickCellBlock(_qyParm_seletedModel.skill_id);
        [self.navigationController popViewControllerAnimated:true];
        return;
    }
    if (self.qyParm_isCer.isNotBlank) {
        [QYCLA_BuriedPointTool insertData:kHMD("apply_select_skills")];
        if ([self.qyParm_seletedModel.certification_flg isEqualToString:@"C"]) {

            [QYCLA_YZEGlobalTool cofigSkillVCModel:[XZSkillDetailModel yy_modelWithDictionary:_qyParm_seletedModel.yy_modelToJSONObject]];
            return;
        }
        if (self.qyParm_question_url.isNotBlank) {
            [QYCLA_YZEGlobalTool qyFunc_pushWebVC: self.qyParm_question_url];
            return;
        }
        QYCLA_NewSkillReqVC *vc = [QYCLA_NewSkillReqVC new];
//        QYCLA_XZSkillCerMainVC *vc = [QYCLA_XZSkillCerMainVC new];
        vc.model = _qyParm_seletedModel;
        vc.html5String = _qyParm_seletedModel.skill_intro;
        [[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor].navigationController pushViewController:vc animated:true];
    } else if (self.haveUrl.isNotBlank) {
        return;
        QYCLA_SkillClassifyMainVC *vc = [QYCLA_SkillClassifyMainVC new];
        vc.model = _qyParm_seletedModel;
        [[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor].navigationController pushViewController:vc animated:true];
    } else {
        QYCLA_SkillDetailSubVC *vc = [QYCLA_SkillDetailSubVC new];
        vc.skill_id = _qyParm_seletedModel.skill_id;
        [self.navigationController pushViewController:vc animated:true];
    }
}



- (CGSize)collectionView:(UICollectionView *)collectionView layout:(UICollectionViewLayout *)collectionViewLayout sizeForItemAtIndexPath:(NSIndexPath *)indexPath{
    return CGSizeMake(kScaleWidth(149), kScaleWidth(self.heig));
}


- (NSArray *)qyParm_categoryDataSourceArray{
    if (!_qyParm_categoryDataSourceArray) {
        _qyParm_categoryDataSourceArray = @[];
    }
    return _qyParm_categoryDataSourceArray;
}

- (UICollectionView *)collectionView{
    if (!_collectionView) {
        
        UICollectionViewFlowLayout *layout = [[UICollectionViewFlowLayout alloc] init];
        layout.minimumLineSpacing = kScaleWidth(14);
        layout.minimumInteritemSpacing = kScaleWidth(12);
        layout.scrollDirection = UICollectionViewScrollDirectionVertical;
        layout.sectionInset = UIEdgeInsetsMake(kScaleWidth(15), kScaleWidth(15), kScaleWidth(15), kScaleWidth(15));

        UICollectionView *collectionView = [[UICollectionView alloc] initWithFrame:CGRectZero collectionViewLayout:layout];
        collectionView.dataSource = self;
        collectionView.delegate = self;
        collectionView.backgroundColor = [UIColor clearColor];
        [collectionView registerClass:[QYCLA_CompanyCategoryCell class] forCellWithReuseIdentifier:kHMD("WQWCompanyCategoryCell")];

        collectionView.showsVerticalScrollIndicator = false;


        _collectionView = collectionView;
    }
    return _collectionView;
}


- (id<UIViewControllerAnimatedTransitioning>)navigationController:(UINavigationController *)navigationController animationControllerForOperation:(UINavigationControllerOperation)operation fromViewController:(UIViewController *)fromVC toViewController:(UIViewController *)toVC{
    if (operation == UINavigationControllerOperationPush  || operation == UINavigationControllerOperationPop) {
        return [[WPushTransition alloc] initWithTransitionType:operation cell:nil];
    }
    return nil;
}





@end
