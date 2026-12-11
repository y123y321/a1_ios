//
//  PatterRuleViewController.m
//  QYPUCT
//
//  Created by panda on 21/8/2024.
//  Copyright © 2024 xuegao. All rights reserved.
//

#import "PatterRuleViewController.h"
#import "PatterRuleGameCollectionViewCell.h"
#import "QYCLA_WHPBtwMgrModel.h"
@interface PatterRuleViewController ()<UICollectionViewDelegate,UICollectionViewDataSource,UICollectionViewDelegateFlowLayout>
@property (nonatomic,strong) UILabel *titleLab;
@property (nonatomic,strong) UILabel *titleRemark;
@property (nonatomic,strong) UILabel *ruleLab;
@property (nonatomic,strong) UILabel *ruleRemark;
@property (nonatomic,strong) UICollectionView *collectionView;

@property (nonatomic,strong) NSArray * listArray;
@end

@implementation PatterRuleViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    // Do any additional setup after loading the view.
    
    self.gk_navTitle = @"拍拍关系";
    self.view.backgroundColor = [UIColor whiteColor];
    
    
    if ([self.room_category isEqualToString:qyParm_MCORoomTagBiding]) {
        self.titleLab.text = @"一.竞拍流程";
        self.titleRemark.text = @"拍关系用户上麦——开始竞拍——达成关系";

        self.ruleLab.text = @"二.玩法说明";
        self.ruleRemark.text = @"1、用户打赏拍关系用户，产生亲密值，当达到起拍值后，用户自动上麦，按照竞拍价格进行排名；\n2、亲密值与钻石比例：1钻石=1亲密值；\n3、倒计时结束后，达到起拍亲密值且亲密值最高的用户，与拍关系用户获得拍卖的关系；\n4、随着亲密值的增加，关系等级也会相应提升，双方可获得更多的关系奖励以及关系特效。\n5、关系类型如下：";
        
        [self requetDataForBiding];
    }else if ([self.room_category isEqualToString:qyParm_MCORoomTagPatted]){
        self.titleLab.text = @"一.牵手流程";
        self.titleRemark.text = @"等待缘分—心动表白—约会成功";

        self.ruleLab.text = @"二.玩法说明";
        self.ruleRemark.text = @"1.麦上用户互相打赏或麦下用户进行助力打赏，产生心动连线；\n每位玩家可以连线多个用户，但只显示最高心动值的连线；\n2.心动值与钻石比例：1钻石=1心动值；\n3.赠送与自己同一边的玩家不会产生心动值；\n4.最后阶段，心动值最高的一对玩家心动值达到设定关系条件的玩家可获得主持人给予的个“关系”；\n5.随着心动值的增加，关系等级也会相应提升，心动值越高，将获得更华丽高级的场景，关系拍也更加炫酷！";
        [self requestData];
    }
}

-(void)requetDataForBiding{
    kWeakSelf
    [[RequestManager shareInstance] qyFunc_requestWithPath:@"user/user/getIntimacyCategoryList" pamameters:nil qySucHandler:^(id  _Nonnull responseObject) {

        NSArray *arr = [NSArray yy_modelArrayWithClass:[QYCLA_WHPBtwCategoryModel class] json:[responseObject[@"d"] yy_modelToJSONString]];
        self.listArray = arr;
        [self.collectionView reloadData];
        
    } otherCodeHandler:^(id  _Nonnull responseObject) {
    } qyFiaHandler:^(NSError * _Nonnull error) {
    } qyParm_endRefresh:^{
    } showLoading:true];
}
-(void)requestData{
    
    [QYCLA_CommonRequestManager qyFunc_btwGetAllIntWithParameters:@{kHMD("to_user_id"):@"10"} qySucHandler:^(id  _Nonnull responseObject) {
        if (!responseObject[@"list"]) {
            return;
        }
        NSArray *arr = [NSArray yy_modelArrayWithClass:[QYCLA_WHPBtwCategoryModel class] json:[responseObject[@"list"] yy_modelToJSONString]];
        self.listArray = arr;
        [self.collectionView reloadData];
    }];
  
}
#pragma mark UICollectionView
- (NSInteger)numberOfSectionsInCollectionView:(UICollectionView *)collectionView{
    return 1;
}
- (NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section{
    return self.listArray.count;;
}
- (UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath{
    PatterRuleGameCollectionViewCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:@"PatterRuleGameCollectionViewCell" forIndexPath:indexPath];
    cell.model = [self.listArray ls_objectAtIndex:indexPath.row];
    return cell;
}



#pragma mark 懒加载
- (UICollectionView *)collectionView{
    if (!_collectionView) {
        UICollectionViewFlowLayout *layout = [[UICollectionViewFlowLayout alloc]init];
        layout.minimumLineSpacing = kScaleWidth(4);
        layout.minimumInteritemSpacing = kScaleWidth(4);
        layout.sectionInset = UIEdgeInsetsMake(kScaleWidth(4), kScaleWidth(16), 0, kScaleWidth(16));
        
        layout.itemSize = CGSizeMake((kWidth - kScaleWidth(16)*2 - kScaleWidth(4)*3) / 4, kScaleWidth(100));
        UICollectionView *collection = [[UICollectionView alloc]initWithFrame:CGRectZero collectionViewLayout:layout];
        collection.showsHorizontalScrollIndicator = NO;
        collection.backgroundColor = [UIColor clearColor];
        collection.bounces = false;
        [collection registerNib:[UINib nibWithNibName:@"PatterRuleGameCollectionViewCell" bundle:nil] forCellWithReuseIdentifier:@"PatterRuleGameCollectionViewCell"];
        
        collection.delegate = self;
        collection.dataSource = self;
        _collectionView = collection;
        [self.view addSubview:_collectionView];
        
        [_collectionView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.right.bottom.equalTo(self.view);
            make.top.equalTo(self.ruleRemark.mas_bottom).offset(kScaleWidth(10));
        }];
    }
    return _collectionView;
}


-(UILabel *)titleLab{
    if (!_titleLab){
        _titleLab = [[UILabel alloc] init];
        _titleLab.textColor = kColor(0x2C2C2C);
        _titleLab.font = kGlobelMediumFont(16);
        [self.view addSubview:_titleLab];
        [_titleLab mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.mas_equalTo(kNavigationBarHeight + kScaleWidth(12));
            make.left.mas_equalTo(kScaleWidth(24));
            make.height.mas_equalTo(14);
        }];
    }
    return _titleLab;
}

-(UILabel *)titleRemark{
    if (!_titleRemark){
        _titleRemark = [[UILabel alloc] init];
        _titleRemark.textColor = kColor(0x636363);
        _titleRemark.font = kGlobelRegularFont(13);
        [self.view addSubview:_titleRemark];
        
        [_titleRemark mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.equalTo(self.titleLab.mas_bottom).offset(kScaleWidth(10));
            make.left.mas_equalTo(kScaleWidth(19));
            make.height.mas_equalTo(14);
        }];
    }
    return _titleRemark;
}

-(UILabel *)ruleLab{
    if (!_ruleLab){
        _ruleLab = [[UILabel alloc] init];
        _ruleLab.textColor = kColor(0x2C2C2C);
        _ruleLab.font = kGlobelMediumFont(16);
        [self.view addSubview:_ruleLab];
        [_ruleLab mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.equalTo(self.titleRemark.mas_bottom).offset(kScaleWidth(20));
            make.left.mas_equalTo(kScaleWidth(24));
            make.height.mas_equalTo(14);
        }];
    }
    return _ruleLab;
}

-(UILabel *)ruleRemark{
    if (!_ruleRemark){
        _ruleRemark = [[UILabel alloc] init];
        _ruleRemark.textColor = kColor(0x636363);
        _ruleRemark.font = kGlobelRegularFont(13);
        _ruleRemark.numberOfLines = 0;
        [self.view addSubview:_ruleRemark];
        [_ruleRemark mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.equalTo(self.ruleLab.mas_bottom).offset(kScaleWidth(10));
            make.left.mas_equalTo(kScaleWidth(19));
            make.right.mas_equalTo(-kScaleWidth(12));
        }];
    }
    return _ruleRemark;
}




@end
