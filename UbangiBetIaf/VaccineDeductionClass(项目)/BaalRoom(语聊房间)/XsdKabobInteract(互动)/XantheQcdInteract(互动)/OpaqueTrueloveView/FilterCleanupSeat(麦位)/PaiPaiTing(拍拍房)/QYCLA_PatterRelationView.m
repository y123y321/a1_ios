//
//  QYCLA_PatterRelationView.m
//  QYPUCT
//
//  Created by panda on 19/8/2024.
//  Copyright © 2024 xuegao. All rights reserved.
//

#import "QYCLA_PatterRelationView.h"
#import "QYCLA_PatterRelationCell.h"
#import "QYCLA_PatterResultView.h"

@interface QYCLA_PatterRelationView ()<UICollectionViewDelegate,UICollectionViewDataSource,UICollectionViewDelegateFlowLayout>

@property(nonatomic, strong) UILabel *leftLab;
@property(nonatomic, strong) UILabel *rightLab;
@property(nonatomic, strong) UILabel *emptyLab;

@property (nonatomic, strong) QYCLA_BUserImageView *leftImageView;
@property (nonatomic, strong) QYCLA_BUserImageView *rightImageView;

@property (nonatomic, strong) UICollectionView *collectionView;
@property (nonatomic, strong) NSMutableArray *listArray;

@end

@implementation QYCLA_PatterRelationView

-(instancetype)initWithFrame:(CGRect)frame{
    if (self = [super initWithFrame:frame]){
        
        self.listArray = [NSMutableArray array];
        [self initView];
        
    }
    return self;
}

-(void)initView{
    
    UIView * alphaView = [[UIView alloc] init];
    alphaView.backgroundColor = kRGBColor(0x000000, 0.3);
    [self addSubview:alphaView];
    alphaView.frame = self.bounds;
    [alphaView addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(alphaClick)]];
    
    
    UIView * contView = [[UIView alloc] init];
    [self addSubview:contView];
    
    [contView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.width.mas_equalTo(kScaleWidth(280));
        make.height.mas_equalTo(kScaleWidth(230));
        make.center.equalTo(self);
    }];
    
    UIImageView *contViewBg = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"patter_relation_title"]];
    contViewBg.contentMode = UIViewContentModeScaleAspectFill;
    [contView addSubview:contViewBg];
    [contViewBg mas_makeConstraints:^(MASConstraintMaker *make) {
        make.edges.equalTo(contView);
    }];
    
    UILabel *titleLab = [[UILabel alloc] init];
    titleLab.textColor = [UIColor whiteColor];
    titleLab.font = kGlobelMediumFont(14);
    titleLab.textAlignment = NSTextAlignmentCenter;
    titleLab.text = @"设置关系";
    [contView addSubview:titleLab];
    [titleLab mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.mas_equalTo(kScaleWidth(7));
        make.centerX.equalTo(contView);
    }];
    
    [contView addSubview:self.leftImageView];
    [self.leftImageView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.width.height.mas_equalTo(kScaleWidth(50));
        make.centerX.equalTo(contView).offset(kScaleWidth(60));
        make.top.mas_equalTo(kScaleWidth(40));
    }];
    
    
    [contView addSubview:self.rightImageView];
    [self.rightImageView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.width.height.mas_equalTo(kScaleWidth(50));
        make.centerX.equalTo(self).offset(-kScaleWidth(60));
        make.top.mas_equalTo(kScaleWidth(40));
    }];
    
    [contView addSubview:self.leftLab];
    [self.leftLab mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.mas_equalTo(self.leftImageView.mas_bottom);
        make.centerX.mas_equalTo(self.leftImageView);
        make.height.mas_equalTo(kScaleWidth(24));
    }];
    
    [contView addSubview:self.rightLab];
    [self.rightLab mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.mas_equalTo(self.rightImageView.mas_bottom);
        make.centerX.mas_equalTo(self.rightImageView);
        make.height.mas_equalTo(kScaleWidth(24));
    }];
    
    UIView *line = [[UIView alloc] init];
    line.backgroundColor = kColor(0x292676);
    [contView addSubview:line];
    [line mas_makeConstraints:^(MASConstraintMaker *make) {
        make.height.mas_equalTo(kScaleWidth(0.5));
        make.top.mas_equalTo(self.leftLab.mas_bottom).offset(kScaleWidth(10));
        make.left.mas_equalTo(kScaleWidth(8));
        make.right.mas_equalTo(-kScaleWidth(8));
    }];
    
    
    [contView addSubview:self.emptyLab];
    [self.emptyLab mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.right.equalTo(contView);
        make.top.mas_equalTo(titleLab.mas_bottom);
        make.bottom.mas_equalTo(line.mas_bottom);
    }];
  
    [contView addSubview:self.collectionView];
    [self.collectionView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.right.bottom.equalTo(contView);
        make.top.mas_equalTo(line.mas_bottom);
    }];
    
    UIButton *sureBtn = [UIButton buttonWithType:UIButtonTypeCustom];
    [sureBtn addTarget:self action:@selector(sureClick) forControlEvents:UIControlEventTouchUpInside];
    sureBtn.backgroundColor = kColor(0x5D40F5);
    [sureBtn setTitle:@"知道了" forState:UIControlStateNormal];
    sureBtn.titleLabel.font = kGlobelMediumFont(15);
    [sureBtn setTitleColor:[UIColor whiteColor] forState:UIControlStateNormal];
    
    sureBtn.layer.cornerRadius = kScaleWidth(19);
    sureBtn.layer.masksToBounds = true;
    [self addSubview:sureBtn];
    
    [sureBtn mas_makeConstraints:^(MASConstraintMaker *make) {
        make.height.mas_equalTo(38);
        make.width.mas_equalTo(170);
        make.top.mas_equalTo(contView.mas_bottom).offset(kScaleWidth(10));
        make.centerX.equalTo(self);
    }];
    
    
    self.leftLab.text = @"";
    self.rightLab.text = @"";
}

-(void)setModel:(PatterRelationModel *)model{
    _model = model;
    
    if (model.users.count != 2) {
        self.leftLab.text = @"";
        self.rightLab.text = @"";
        self.leftImageView.hidden = true;
        self.rightImageView.hidden = true;
        self.emptyLab.hidden = false;
        self.collectionView.hidden = true;

        return;
    }
    
    PatterUsers * user00 = model.users.firstObject;
    PatterUsers * user01 = model.users.lastObject;

    self.leftLab.text = user00.nickname;
    self.rightLab.text = user01.nickname;
    [self.leftImageView qyFunc_setImagePlaceWithUrl:user00.avatar];
    [self.rightImageView qyFunc_setImagePlaceWithUrl:user01.avatar];

    self.emptyLab.hidden = true;
    self.collectionView.hidden = false;
    
    PatterCategory * categoryModel = [[PatterCategory alloc] init];
    categoryModel.intimacy_category_name = @"不设置";
    categoryModel.intimacy_category_id = @"0";
    categoryModel.selete = false;
    [self.listArray addObject:categoryModel];
    [self.listArray addObjectsFromArray:model.intimate_list.category];
    [self.collectionView reloadData];
   
}

-(void)sureClick{
    
    NSMutableDictionary * dic = [NSMutableDictionary dictionary];
    dic[@"room_id"] = self.roomId;
    
    PatterCategory * model;

    if (self.model.intimate_list.category.count == 0){
        dic[@"intimacy_category_id"] = @"";
        dic[@"bind_users"] = @"";
    }else{
        for (PatterCategory *currentModel in self.listArray) {
            if (currentModel.selete){
                model = currentModel;
                break;
            }
        }
        
        if (model == nil){
            [Toast showTipsViewWithString:@"请选择一个设置"];
            return;
        }
        
        if ([model.intimacy_category_name isEqualToString:@"不设置"]){
            dic[@"intimacy_category_id"] = @"";
            dic[@"bind_users"] = @"";
        }else{
            dic[@"intimacy_category_id"] = model.intimacy_category_id;
            PatterUsers * user00 = self.model.users.firstObject;
            PatterUsers * user01 = self.model.users.lastObject;
            dic[@"bind_users"] = [NSString stringWithFormat:@"%@,%@",user00.user_id,user01.user_id];
        }
        
    }
    kWeakSelf
    [[RequestManager shareInstance] qyFunc_requestWithPath:@"live/patted_room/relationshipBinding" pamameters:dic qySucHandler:^(id  _Nonnull responseObject) {
        [self removeFromSuperview];
        
        [QYCLA_YZEGlobalTool qyFunc_clearSeatHoneyWithSeat_number:@"-1" room_id:weakSelf.roomId];

    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    }];
}
-(void)alphaClick{
    [self removeFromSuperview];
}


#pragma mark UICollectionView
- (NSInteger)numberOfSectionsInCollectionView:(UICollectionView *)collectionView{
    return 1;
}
- (NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section{
    return self.listArray.count;;
}
- (UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath{
    QYCLA_PatterRelationCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:@"QYCLA_PatterRelationCell" forIndexPath:indexPath];
    cell.day = self.model.intimate_list.days;
    cell.model = [self.listArray ls_objectAtIndex:indexPath.row];
    return cell;
}

- (void)collectionView:(UICollectionView *)collectionView didSelectItemAtIndexPath:(NSIndexPath *)indexPath{
    PatterCategory * model = [self.listArray ls_objectAtIndex:indexPath.row];
    for (PatterCategory *currentModel in self.listArray) {
        if ([currentModel.intimacy_category_id isEqualToString:model.intimacy_category_id]){
            currentModel.selete = true;
        }else{
            currentModel.selete = false;
        }
    }
    [self.collectionView reloadData];
}

#pragma mark 懒加载
- (UICollectionView *)collectionView{
    if (!_collectionView) {
        UICollectionViewFlowLayout *layout = [[UICollectionViewFlowLayout alloc]init];
        layout.minimumLineSpacing = kScaleWidth(4);
        layout.minimumInteritemSpacing = kScaleWidth(4);
        layout.sectionInset = UIEdgeInsetsMake(kScaleWidth(10), kScaleWidth(28), 0, kScaleWidth(24));
        
        layout.itemSize = CGSizeMake(kScaleWidth(70), kScaleWidth(28));
        UICollectionView *collection = [[UICollectionView alloc]initWithFrame:CGRectZero collectionViewLayout:layout];
        collection.showsHorizontalScrollIndicator = NO;
        collection.backgroundColor = [UIColor clearColor];
        collection.bounces = false;
        [collection registerNib:[UINib nibWithNibName:@"QYCLA_PatterRelationCell" bundle:nil] forCellWithReuseIdentifier:@"QYCLA_PatterRelationCell"];
        
        collection.delegate = self;
        collection.dataSource = self;
        _collectionView = collection;
    }
    return _collectionView;
}

-(UILabel *)leftLab{
    if (!_leftLab){
        _leftLab = [[UILabel alloc] init];
        _leftLab.textColor = [UIColor whiteColor];
        _leftLab.font = kGlobelRegularFont(12);
        _leftLab.textAlignment = NSTextAlignmentCenter;
    }
    return _leftLab;
}
-(UILabel *)rightLab{
    if (!_rightLab){
        _rightLab = [[UILabel alloc] init];
        _rightLab.textColor = [UIColor whiteColor];
        _rightLab.font = kGlobelRegularFont(12);
        _rightLab.textAlignment = NSTextAlignmentCenter;
    }
    return _rightLab;
}

-(UILabel *)emptyLab{
    if (!_emptyLab){
        _emptyLab = [[UILabel alloc] init];
        _emptyLab.textColor = [UIColor whiteColor];
        _emptyLab.font = kGlobelMediumFont(17);
        _emptyLab.textAlignment = NSTextAlignmentCenter;
        _emptyLab.text = @"无关系设置";
    }
    return _emptyLab;
}


-(QYCLA_BUserImageView *)leftImageView{
    if (!_leftImageView){
        _leftImageView = [[QYCLA_BUserImageView alloc] init];
        _leftImageView.layer.masksToBounds = YES;
        _leftImageView.backgroundColor = [UIColor whiteColor];
        _leftImageView.layer.cornerRadius = kScaleWidth(50) * 0.5;
        _leftImageView.contentMode = UIViewContentModeScaleAspectFill;
    }
    return _leftImageView;
}

-(QYCLA_BUserImageView *)rightImageView{
    if (!_rightImageView){
        _rightImageView = [[QYCLA_BUserImageView alloc] init];
        _rightImageView.backgroundColor = [UIColor whiteColor];
        _rightImageView.layer.masksToBounds = YES;
        _rightImageView.layer.cornerRadius = kScaleWidth(50) * 0.5;
        _rightImageView.contentMode = UIViewContentModeScaleAspectFill;
        
    }
    return _rightImageView;
}
@end
