//
//  TFBtwRelationView.m
//  QYPUCT
//
//  Created by panda on 12/11/2024.
//  Copyright © 2024 xuegao. All rights reserved.
//

#import "TFBtwRelationView.h"
#import "TFRelationCollectionViewCell.h"
#import "HistoryCollectionViewFlowLayout.h"

@interface TFBtwRelationView ()<UICollectionViewDataSource,UICollectionViewDelegate,UICollectionViewDelegateFlowLayout>
@property (nonatomic,weak)  UIImageView *imgBg;
@property(nonatomic, weak) QYCLA_BUserImageView *lefticonView;
@property(nonatomic, weak) QYCLA_BUserImageView *righticonView;
@property(nonatomic, weak) YYLabel *nickLab;
@property(nonatomic, weak) UILabel *relationValueLab;
@property(nonatomic, weak) UILabel *userLevel;
@property(nonatomic, weak) YYLabel *levelContet;

@property (nonatomic,weak)  UIImageView *leftLevelImg;
@property (nonatomic,weak)  UIImageView *rightLevelImg;
@property(nonatomic, weak) UILabel *currentLevelBg;


@property (nonatomic,weak) UICollectionView *collectionView;
@property(nonatomic,strong) NSMutableArray *userList;
@property (nonatomic,strong)  UIImageView *iconImg;

@end

@implementation TFBtwRelationView

- (instancetype)initWithFrame:(CGRect)frame
{
    self = [super initWithFrame:frame];
    if (self) {
        
        self.userList = [NSMutableArray array];
        [self initView];
    }
    return self;
}

-(UIImageView *)iconImg{
    if (!_iconImg) {
        _iconImg = [[UIImageView alloc] init];
        _iconImg.contentMode =UIViewContentModeScaleToFill;
    }
    return _iconImg;
}

-(void)initView{
    
    UIImageView *imgBg = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"btw_relation_center_bg"]];
    [self addSubview:imgBg];
    self.imgBg = imgBg;
    
    QYCLA_BUserImageView *rightImg = [QYCLA_BUserImageView new];
    [self addSubview:rightImg];
    QYCLA_BUserImageView *leftImg = [QYCLA_BUserImageView new];
    [self addSubview:leftImg];

    leftImg.layer.cornerRadius = kScaleWidth(25);
    leftImg.layer.masksToBounds = true;
    leftImg.layer.borderColor = kColor(0xffffff).CGColor;
    leftImg.layer.borderWidth = 1;
    
    rightImg.layer.cornerRadius = kScaleWidth(25);
    rightImg.layer.masksToBounds = true;
    rightImg.layer.borderColor = kColor(0xffffff).CGColor;
    rightImg.layer.borderWidth = 1;

    self.lefticonView = leftImg;
    self.righticonView = rightImg;
    
    YYLabel *nickLab = [[YYLabel alloc] init];
    nickLab.textAlignment = NSTextAlignmentCenter;
    [self addSubview:nickLab];
    self.nickLab = nickLab;
    

    UILabel *relationLab = [UILabel newLabByColor:kColor(0x664216) font:kGlobelMediumFont(12)];
    relationLab.text = @"亲密度：";
    [self addSubview:relationLab];
    self.relationValueLab = relationLab;
    
    UILabel *userLevel = [UILabel newLabByColor:kColor(0xE9D19D) font:kGlobelSemiboldFont(15)];
    [self addSubview:userLevel];
    self.userLevel = userLevel;
    
  
    HistoryCollectionViewFlowLayout * layout = [[HistoryCollectionViewFlowLayout alloc] init];
    layout.minimumInteritemSpacing = 0;
    layout.minimumLineSpacing = 0;
    layout.listItemSpace = 0;
    layout.sectionInset = UIEdgeInsetsMake(0, kScaleWidth(12), 0, 0);
    
    UICollectionView *collectionView = [[UICollectionView alloc] initWithFrame:CGRectZero collectionViewLayout:layout];
    collectionView.backgroundColor = [UIColor clearColor];
    collectionView.dataSource = self;
    collectionView.delegate = self;
    [collectionView qyFunc_contentInsetAdjustmentBehavior];
    [collectionView registerClass:[TFRelationCollectionViewCell class] forCellWithReuseIdentifier:@"TFRelationCollectionViewCell"];
    [self addSubview:collectionView];
    self.collectionView = collectionView;
    
    UIView * footView = [[UIView alloc] init];
    [self addSubview:footView];
    
    UIImageView *leftLevelImg = [[UIImageView alloc] init];
    [footView addSubview:leftLevelImg];
    self.leftLevelImg = leftLevelImg;
    UIImageView *rightLevelImg = [[UIImageView alloc] init];
    [footView addSubview:rightLevelImg];
    self.rightLevelImg = rightLevelImg;
    
    UILabel *levelBg = [[UILabel alloc] init];
    levelBg.layer.cornerRadius = kScaleWidth(2);
    levelBg.layer.masksToBounds = true;
    levelBg.backgroundColor = kColor(0x433C37);
    [footView addSubview:levelBg];
    
    UILabel *currentLevelBg = [[UILabel alloc] init];
    currentLevelBg.layer.cornerRadius = kScaleWidth(2);
    currentLevelBg.layer.masksToBounds = true;
    currentLevelBg.backgroundColor = kColor(0xE9C68D);
    [footView addSubview:currentLevelBg];
    self.currentLevelBg = currentLevelBg;
    
    UILabel *dotLevel = [[UILabel alloc] init];
    dotLevel.layer.cornerRadius = kScaleWidth(5);
    dotLevel.layer.masksToBounds = true;
    dotLevel.backgroundColor = kColor(0xE9C68D);
    [footView addSubview:dotLevel];
    
    YYLabel *levelContet = [[YYLabel alloc] init];
    levelContet.textAlignment = NSTextAlignmentCenter;
    [footView addSubview:levelContet];
    self.levelContet = levelContet;
    
    [footView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.right.equalTo(imgBg);
        make.height.offset(kScaleWidth(50));
        make.bottom.offset(0);
    }];
    
    [imgBg mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.offset(kScaleWidth(16));
        make.right.offset(-kScaleWidth(16));
        make.top.offset(kScaleWidth(0));
        make.bottom.equalTo(footView.mas_top);
    }];
    
 
    [leftImg mas_makeConstraints:^(MASConstraintMaker *make) {
        make.height.offset(kScaleWidth(50));
        make.width.offset(kScaleWidth(50));
        make.left.equalTo(imgBg).offset(kScaleWidth(14));
        make.top.equalTo(imgBg).offset(kScaleWidth(10));
    }];
    
    [rightImg mas_makeConstraints:^(MASConstraintMaker *make) {
        make.height.offset(kScaleWidth(50));
        make.width.offset(kScaleWidth(50));
        make.left.equalTo(imgBg).offset(kScaleWidth(43));
        make.top.equalTo(leftImg);
    }];
    
    [nickLab mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(rightImg).offset(kScaleWidth(4));
        make.left.equalTo(rightImg.mas_right).offset(kScaleWidth(12));
    }];
    
    [relationLab mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(nickLab.mas_bottom).offset(kScaleWidth(4));
        make.height.offset(kScaleWidth(20));
        make.left.equalTo(nickLab);
    }];

    [userLevel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.right.equalTo(imgBg).offset(-kScaleWidth(20));
        make.top.equalTo(imgBg).offset(kScaleWidth(6));
        make.height.offset(kScaleWidth(18));
    }];

  
    
    [collectionView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.right.left.equalTo(imgBg);
        make.height.offset(kScaleWidth(40));
        make.bottom.equalTo(imgBg);
    }];
    
    
    [levelContet mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerX.offset(0);
        make.bottom.offset(0);
        make.height.offset(kScaleWidth(18));
    }];
    
    [leftLevelImg mas_makeConstraints:^(MASConstraintMaker *make) {
        make.width.offset(kScaleWidth(60));
        make.height.offset(kScaleWidth(20));
        make.left.offset(0);
        make.top.offset(kScaleWidth(12));
    }];
    
    [rightLevelImg mas_makeConstraints:^(MASConstraintMaker *make) {
        make.width.offset(kScaleWidth(60));
        make.height.offset(kScaleWidth(20));
        make.right.offset(0);
        make.top.equalTo(leftLevelImg);
    }];
    
    CGFloat width = kWidth - kScaleWidth(164);
    [levelBg mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(leftLevelImg.mas_right).offset(kScaleWidth(6));
//        make.right.equalTo(rightLevelImg.mas_left).offset(-kScaleWidth(6));
        make.centerY.equalTo(leftLevelImg);
        make.height.offset(kScaleWidth(4));
        make.width.offset(width);
    }];
    
    [currentLevelBg mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(levelBg);
        make.centerY.equalTo(levelBg);
        make.height.offset(kScaleWidth(4));
        make.width.offset(0);
    }];
    
    [dotLevel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.width.height.offset(kScaleWidth(10));
        make.centerY.equalTo(currentLevelBg);
        make.left.equalTo(currentLevelBg.mas_right).offset(-kScaleWidth(5));
    }];
    
    
  

}

-(NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section{
  
    return self.userList.count;
}

//cell 的高度
- (CGSize)collectionView:(UICollectionView *)collectionView layout:(UICollectionViewLayout*)collectionViewLayout sizeForItemAtIndexPath:(NSIndexPath *)indexPath
{
    return CGSizeMake(kScaleWidth(40), kScaleWidth(40));
}
-(UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath
{
    TFRelationCollectionViewCell * cell = [collectionView dequeueReusableCellWithReuseIdentifier:@"TFRelationCollectionViewCell" forIndexPath:indexPath];
    UserIntimacys *model = [self.userList ls_objectAtIndex:indexPath.row];
    cell.model = model;
    return cell;
}


-(void)initData:(TFBtwRelationModel *)model cateModel:(IntimacyCategoryModel *)cateModel user:(QYCLA_UserModel *)user{
    if (model.user_intimacys.count > 1){
        self.imgBg.image = [UIImage imageNamed:@"btw_relation_center_more_bg"];
    }else{
        self.imgBg.image = [UIImage imageNamed:@"btw_relation_center_bg"];
    }
    
    
    [self.iconImg qyFunc_setImageWithUrl:cateModel.intimacy_category_icon_3];
    self.iconImg.size = CGSizeMake(kScaleWidth(28), kScaleWidth(18));
    
    NSMutableAttributedString *leftNick = [[NSMutableAttributedString alloc] initWithString:user.user_nickname];
    leftNick.yy_font = kGlobelMediumFont(12);
    leftNick.yy_color = kColor(0x201B13);
    
    
    NSMutableAttributedString *imgNick = [NSMutableAttributedString yy_attachmentStringWithContent:self.iconImg contentMode:UIViewContentModeScaleAspectFit attachmentSize:CGSizeMake(kScaleWidth(28), kScaleWidth(18)) alignToFont:kGlobelRegularFont(11) alignment:YYTextVerticalAlignmentCenter];
    
    NSMutableAttributedString *rightNick = [[NSMutableAttributedString alloc] initWithString:model.user_nickname];
    rightNick.yy_font = kGlobelMediumFont(12);
    rightNick.yy_color = kColor(0x201B13);
    
    [leftNick appendAttributedString:imgNick];
    [leftNick appendAttributedString:rightNick];
    self.nickLab.attributedText = leftNick;

    [self.lefticonView qyFunc_setImageWithUrl:user.user_avatar];
    [self.righticonView qyFunc_setImageWithUrl:model.user_avatar];
    
    self.relationValueLab.text = [NSString stringWithFormat:@"亲密度：%@",model.user_exp];
    
    self.userLevel.text = [NSString stringWithFormat:@"LV.%@",model.user_level];
    
    if (model.user_intimacys.count > 1){
        self.userList = [[NSMutableArray alloc] initWithArray:model.user_intimacys];
        [self.userList removeFirstObject];
    }else{
        [self.userList removeAllObjects];
    }
    [self.collectionView reloadData];
    
    
    [self.leftLevelImg qyFunc_setImageWithUrl:model.level_icon_prev];
    [self.rightLevelImg qyFunc_setImageWithUrl:model.level_icon_next];
    
    
    CGFloat width = kWidth - kScaleWidth(164);

    if (model.user_exp.floatValue > model.level_exp_end.floatValue) {
       
        NSMutableAttributedString *str = [[NSMutableAttributedString alloc] initWithString:@"恭喜你已经达到满级了"];
        str.yy_font = kGlobelMediumFont(11);
        str.yy_color = kColor(0xffffff);
        self.levelContet.attributedText = str;
        
        [self.currentLevelBg mas_updateConstraints:^(MASConstraintMaker *make) {
            make.width.offset(width);
        }];
    }else{
        
        NSMutableAttributedString *str = [[NSMutableAttributedString alloc] initWithString:[NSString stringWithFormat:@"距离升级至%@ Lv.%d 还需",model.intimacy_category_name,(model.user_level.intValue +1)]];
        str.yy_font = kGlobelMediumFont(11);
        str.yy_color = kColor(0xffffff);
        
        CGFloat valueSpace = model.level_exp_end.floatValue - model.user_exp.floatValue;
        NSMutableAttributedString *value = [[NSMutableAttributedString alloc] initWithString:[NSString stringWithFormat:@"%.0f",valueSpace]];
        value.yy_font = kGlobelMediumFont(11);
        value.yy_color = kColor(0xE9C68D);
        
        NSMutableAttributedString *str01 = [[NSMutableAttributedString alloc] initWithString:@"亲密值"];
        str01.yy_font = kGlobelMediumFont(11);
        str01.yy_color = kColor(0xffffff);
        
        [str appendAttributedString:value];
        [str appendAttributedString:str01];

        self.levelContet.attributedText = str;
        
        
        CGFloat ratio = model.user_exp.floatValue / model.level_exp_end.floatValue;
        CGFloat spaceWidth = ratio * width;
       
        [self.currentLevelBg mas_updateConstraints:^(MASConstraintMaker *make) {
            make.width.offset(spaceWidth);
        }];
    }
      
   
}



@end
