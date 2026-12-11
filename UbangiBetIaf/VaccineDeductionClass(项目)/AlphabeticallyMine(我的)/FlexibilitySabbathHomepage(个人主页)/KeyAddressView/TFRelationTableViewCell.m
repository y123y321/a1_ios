//
//  TFRelationTableViewCell.m
//  QYPUCT
//
//  Created by panda on 6/11/2024.
//  Copyright © 2024 xuegao. All rights reserved.
//

#import "TFRelationTableViewCell.h"
#import "QYCLA_WHPUserIconView.h"
#import "HistoryCollectionViewFlowLayout.h"
#import "TFRelationCollectionViewCell.h"

@interface TFRelationTableViewCell ()<UICollectionViewDelegate,UICollectionViewDataSource,UICollectionViewDelegateFlowLayout>
@property (nonatomic,weak)  UIImageView *imgBg;
@property(nonatomic, weak) QYCLA_WHPUserIconView *lefticonView;
@property(nonatomic, weak) QYCLA_WHPUserIconView *righticonView;
@property(nonatomic, weak) UILabel *leftLab;
@property(nonatomic, weak) UILabel *rightLab;
@property(nonatomic, weak) UILabel *relationLab;
@property (nonatomic,weak)  UIImageView *relationImg;

@property (nonatomic,weak) UICollectionView *collectionView;
@property (nonatomic,strong) NSMutableArray *userList;
@property (nonatomic,strong) TFBtwRelationModel * model;
@end

@implementation TFRelationTableViewCell

-(instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier{
    if (self = [super initWithStyle:style reuseIdentifier:reuseIdentifier]) {
        
        self.selectionStyle = UITableViewCellSelectionStyleNone;
        self.backgroundColor = kBackgroundColor;
        self.contentView.backgroundColor = kBackgroundColor;
        self.userList = [NSMutableArray array];
        [self initView];
    }
    return self;
}

-(void)initView{
    
    UIImageView *imgBg = [[UIImageView alloc] init];
    imgBg.layer.cornerRadius = kScaleWidth(10);
    imgBg.layer.masksToBounds = true;
    [self.contentView addSubview:imgBg];
    self.imgBg = imgBg;
    
    QYCLA_WHPUserIconView *leftImg = [QYCLA_WHPUserIconView new];
    [self.contentView addSubview:leftImg];
    QYCLA_WHPUserIconView *rightImg = [QYCLA_WHPUserIconView new];
    [self.contentView addSubview:rightImg];

    kWeakSelf
    [rightImg addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithActionBlock:^(id  _Nonnull sender) {
        [QYCLA_YZEGlobalTool qyFunc_pushUserHomePage:weakSelf.model.user_id];
    }]];

    leftImg.qyParm_avatarImageView.layer.borderColor = kColor(0xffffff).CGColor;
    leftImg.qyParm_avatarImageView.layer.borderWidth = 2;
    
    rightImg.qyParm_avatarImageView.layer.borderColor = kColor(0xffffff).CGColor;
    rightImg.qyParm_avatarImageView.layer.borderWidth = 2;

    self.lefticonView = leftImg;
    self.righticonView = rightImg;
    
    UILabel *leftLab = [UILabel newLabByColor:kColor(0x201B13) font:kGlobelMediumFont(12)];
    leftLab.textAlignment = NSTextAlignmentCenter;
    [self.contentView addSubview:leftLab];
    UILabel *rightLab = [UILabel newLabByColor:kColor(0x201B13) font:kGlobelMediumFont(12)];
    rightLab.textAlignment = NSTextAlignmentCenter;
    [self.contentView addSubview:rightLab];
    
    self.leftLab = leftLab;
    self.rightLab = rightLab;
    
    UIImageView *relationImg = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@""]];
    [self.contentView addSubview:relationImg];
    self.relationImg = relationImg;
    
    UILabel *relationTitle = [UILabel newLabByColor:kColor(0x664C4C) font:kGlobelMediumFont(11)];
    relationTitle.text = @"关系剩余";
    [self.contentView addSubview:relationTitle];
    
    UILabel *relationLab = [UILabel newLabByColor:kColor(0x7D4040) font:kGlobelMediumFont(12)];
    relationLab.textAlignment = NSTextAlignmentCenter;
    relationLab.backgroundColor = kColor(0xFFFFFF);
    relationLab.layer.cornerRadius = kScaleWidth(6);
    relationLab.layer.masksToBounds = true;
    relationLab.layer.borderWidth = kScaleWidth(1);
    relationLab.layer.borderColor = kColor(0xFDECBB).CGColor;
    [self.contentView addSubview:relationLab];
    self.relationLab = relationLab;
    
    
    HistoryCollectionViewFlowLayout * layout = [[HistoryCollectionViewFlowLayout alloc] init];
    layout.minimumInteritemSpacing = 0;
    layout.minimumLineSpacing = 0;
    layout.listItemSpace = 0;
    layout.sectionInset = UIEdgeInsetsMake(0, kScaleWidth(12),0, 0);
    
    UICollectionView *collectionView = [[UICollectionView alloc] initWithFrame:CGRectZero collectionViewLayout:layout];
    collectionView.backgroundColor = [UIColor clearColor];
    collectionView.dataSource = self;
    collectionView.delegate = self;
    [collectionView qyFunc_contentInsetAdjustmentBehavior];
    [collectionView registerClass:[TFRelationCollectionViewCell class] forCellWithReuseIdentifier:@"TFRelationCollectionViewCell"];
    [self.contentView addSubview:collectionView];
    self.collectionView = collectionView;
    
    
    [imgBg mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.offset(kScaleWidth(16));
        make.right.offset(-kScaleWidth(16));
        make.top.offset(kScaleWidth(5));
        make.bottom.offset(-kScaleWidth(5));
    }];
    [leftImg mas_makeConstraints:^(MASConstraintMaker *make) {
        make.height.offset(kScaleWidth(74));
        make.width.offset(kScaleWidth(74));
        make.left.offset(kScaleWidth(50));
        make.top.equalTo(imgBg).offset(kScaleWidth(2));
    }];
    
    [rightImg mas_makeConstraints:^(MASConstraintMaker *make) {
        make.height.offset(kScaleWidth(74));
        make.width.offset(kScaleWidth(74));
        make.right.offset(-kScaleWidth(50));
        make.top.equalTo(imgBg).offset(kScaleWidth(2));
    }];
    [leftLab mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerX.equalTo(leftImg);
        make.top.equalTo(leftImg.mas_bottom);
        make.width.offset(kScaleWidth(80));
    }];
    [rightLab mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerX.equalTo(rightImg);
        make.top.equalTo(rightImg.mas_bottom);
        make.width.offset(kScaleWidth(80));
    }];
    
    [relationLab mas_makeConstraints:^(MASConstraintMaker *make) {
        make.height.offset(kScaleWidth(30));
        make.centerX.offset(0);
        make.width.offset(kScaleWidth(110));
        make.centerY.equalTo(leftLab);
    }];
    [relationTitle mas_makeConstraints:^(MASConstraintMaker *make) {
        make.bottom.equalTo(relationLab.mas_top).offset(-kScaleWidth(2));
        make.height.offset(kScaleWidth(20));
        make.centerX.offset(0);
    }];
    
    [relationImg mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(leftImg).offset(kScaleWidth(12));
        make.centerX.offset(kScaleWidth(0));
        make.width.offset(kScaleWidth(94));
        make.height.offset(kScaleWidth(30));

    }];
    
    [collectionView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.right.left.equalTo(imgBg);
        make.height.offset(kScaleWidth(40));
        make.bottom.equalTo(imgBg);
    }];
    self.rightLab.text = @"虚位以待";
    self.leftLab.text = @"虚位以待";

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

-(void)collectionView:(UICollectionView *)collectionView didSelectItemAtIndexPath:(NSIndexPath *)indexPath{
    
    UserIntimacys *model = [self.userList ls_objectAtIndex:indexPath.row];
    [QYCLA_YZEGlobalTool qyFunc_pushUserHomePage:model.user_id];
    
}

-(void)initData:(TFBtwRelationModel *)model user:(QYCLA_UserModel *)user{
    
    self.model = model;
    
    self.imgBg.backgroundColor =[UIColor colorWithHex:model.intimacy_category_bg_color];
    

    
    self.leftLab.text = user.user_nickname;
    self.rightLab.text = model.user_nickname;

    [self.lefticonView.qyParm_avatarImageView qyFunc_setImageWithUrl:user.user_avatar];
    [self.righticonView.qyParm_avatarImageView qyFunc_setImageWithUrl:model.user_avatar];
    
    [self.relationImg qyFunc_setImageWithUrl:model.level_icon_prev];
    
    NSString *timeText = @"";
    if ([model.build_hour_duration isEqualToString:@"-1"] ) {
        timeText = @"永久";
    }else{
        timeText = [NSString stringWithFormat:@"%@天%@时%@分",model.build_day_duration,model.build_hour_duration,model.build_minute_duration];
    }
    self.relationLab.text = timeText;
    
    if (model.user_intimacys.count > 1){
        self.userList = [[NSMutableArray alloc] initWithArray:model.user_intimacys];
        [self.userList removeFirstObject];
    }else{
        [self.userList removeAllObjects];
    }
    [self.collectionView reloadData];
}

- (void)setSelected:(BOOL)selected animated:(BOOL)animated {
    [super setSelected:selected animated:animated];
    
}

@end
