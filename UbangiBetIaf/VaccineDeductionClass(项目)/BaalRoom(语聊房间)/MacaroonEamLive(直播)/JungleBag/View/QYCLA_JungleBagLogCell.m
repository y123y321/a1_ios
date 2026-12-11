//
//  QYCLA_JungleBagLogCell.m
//  QYPUCT
//
//  Created by wqw on 2022/4/20.
//  Copyright © 2022 xuegao. All rights reserved.
//

#import "QYCLA_JungleBagLogCell.h"
#import "WHC_AutoLayout.h"
#import "QYCLA_LiveJungleBagModel.h"

@interface QYCLA_JungleBagLogItemCell : UICollectionViewCell

@property(nonatomic, strong) SDAnimatedImageView *giftImg;
@property(nonatomic, strong) UILabel *giftLab;

@property(nonatomic, strong) QYCLA_JungleGiftDetailModel *model;

@end

@implementation QYCLA_JungleBagLogItemCell

- (instancetype)initWithFrame:(CGRect)frame
{
    self = [super initWithFrame:frame];
    if (self) {
        [self setupView];
    }
    return self;
}

- (void)setupView {
    SDAnimatedImageView *gifImg = [SDAnimatedImageView new];
    self.giftImg = gifImg;
    [self.contentView addSubview:gifImg];
    gifImg.whc_SizeWH(kScaleWidth(40)).whc_CenterX(0).whc_TopSpace(kScaleWidth(8));
    
    UILabel *gitLab = [UILabel newLabByColor:kColor(0xFEF850) font:kGlobelRegularFont(9)];
    self.giftLab = gitLab;
    [self.contentView addSubview:gitLab];
    gitLab.whc_CenterX(0).whc_TopSpaceToView(2, gifImg);
}

- (void)setModel:(QYCLA_JungleGiftDetailModel *)model{
    _model = model;
    [self.giftImg qyFunc_setImageWithUrl:model.gift_logo];
    
    self.giftLab.text = [NSString stringWithFormat:@"%@ x%@",model.gift_name,model.gift_number];

}

@end




@interface QYCLA_JungleBagLogCell()<UICollectionViewDataSource,UICollectionViewDelegate>

@property(nonatomic, strong) UILabel *timeLab;
@property(nonatomic, strong) UILabel *leftLab;
@property(nonatomic, strong) UILabel *topLab;
@property(nonatomic, strong) QYCLA_BUserImageView *userImg;

@property(nonatomic, strong) UICollectionView *collectionView;

@property(nonatomic, strong) NSArray *dataArray;

@property(nonatomic, strong) UIView  *lineView;
@end

@implementation QYCLA_JungleBagLogCell

- (void)awakeFromNib {
    [super awakeFromNib];
    // Initialization code
}

- (void)setSelected:(BOOL)selected animated:(BOOL)animated {
    [super setSelected:selected animated:animated];

}


- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier {
    if (self = [super initWithStyle:style reuseIdentifier:reuseIdentifier]) {
        self.dataArray = @[];
        [self setupView];
    }
    return self;
}



- (void)ksetDataModel:(QYCLA_JungleBagLogModel *)model :(BOOL)ismyLive{
    self.leftLab.text = ismyLive?@"来自": @"为";
    
    self.timeLab.text = [model.user_jungle_star_log_create_time qyFunc_returnDateFromTimeStamp];
    [self.userImg qyFunc_setImageWithUrl:model.user_avatar];
    
    NSMutableAttributedString *att = [QYCLA_YZEGlobalTool qyFunc_markString:model.user_nickname color:kColor(0xFEF850) font:kGlobelMediumFont(12)];
    [att appendAttributedString:[QYCLA_YZEGlobalTool qyFunc_markString:[NSString stringWithFormat:@" %@丛林福袋*%@",ismyLive?@"赠送的":@"开启",model.user_jungle_star_log_times] color:kColor(0xD2FFEB) font:kGlobelMediumFont(12)]];
    self.topLab.attributedText = att;
    
    self.dataArray = model.user_jungle_star_log_detail;
    [self.collectionView reloadData];
    
    [self.lineView removeAllSubviews];
    NSInteger line = ceil(self.dataArray.count / 4.0);
    if (line > 1) {
        for (int i = 1; i<line; i++) {
            UIImageView *line = [UIImageView qyFunc_markImageByName:@"jungle_rc_line"];
            [self.lineView addSubview:line];
            line.whc_Size(kScaleWidth(257), kScaleWidth(2)).whc_CenterX(0).whc_TopSpace(kScaleWidth(70 * i + 75 - 12));
        }
    }
}



- (NSInteger)numberOfSectionsInCollectionView:(UICollectionView *)collectionView {
    return 1;
}

- (NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section {
    return self.dataArray.count;
}

- (UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath {
    
    QYCLA_JungleBagLogItemCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:@"cell" forIndexPath:indexPath];
        
    cell.model = self.dataArray[indexPath.row];
    
    return cell;
}



- (void)setupView {
    UIView *conview = [UIView new];
    conview.backgroundColor = kColor(0x068F60);
    conview.layer.cornerRadius = kScaleWidth(10);
    [self.contentView addSubview:conview];
    [conview whc_AutoSize:kScaleWidth(10) top:0 right:kScaleWidth(10) bottom:kScaleWidth(10)];
    
    UIView *lineView = [UIView new];
    self.lineView = lineView;
    [conview addSubview:lineView];
    [lineView whc_AutoSize:0 top:0 right:0 bottom:0];
    
    UIImageView *timbg = [UIImageView qyFunc_markImageByName:@"jungle_rc_time"];
    [conview addSubview:timbg];
    [conview addSubview:self.timeLab];
    [conview addSubview:self.leftLab];
    [conview addSubview:self.userImg];
    [conview addSubview:self.topLab];

    timbg.whc_Size(kScaleWidth(135), kScaleWidth(19)).whc_LeftSpace(0).whc_TopSpace(kScaleWidth(8));
    self.timeLab.whc_CenterYToView(0, timbg).whc_LeftSpace(kScaleWidth(9));
    self.leftLab.whc_LeftSpace(kScaleWidth(9)).whc_TopSpace(kScaleWidth(40));
    self.userImg.whc_SizeWH(kScaleWidth(24)).whc_LeftSpaceToView(3, self.leftLab).whc_CenterYToView(0, self.leftLab);
    self.topLab.whc_CenterYToView(0, self.leftLab).whc_LeftSpaceToView(3, self.userImg);
    
    self.userImg.layer.cornerRadius = kScaleWidth(12);
    self.userImg.layer.masksToBounds = true;
    
    [conview addSubview:self.collectionView];
    self.collectionView.whc_LeftSpace(0).whc_TopSpace(kScaleWidth(65)).whc_RightSpace(0).whc_BottomSpace(0);
    
}

- (UILabel *)timeLab{
    if (!_timeLab) {
        _timeLab = [UILabel newLabByColor:kRGBColor(0xD2FFEB, 0.7) font:kGlobelRegularFont(10)];
    }
    return _timeLab;
}

- (UILabel *)leftLab{
    if (!_leftLab) {
        _leftLab = [UILabel newLabByColor:kColor(0xD2FFEB) font:kGlobelMediumFont(12)];
    }
    return _leftLab;
}
- (UILabel *)topLab{
    if (!_topLab) {
        _topLab = [UILabel newLabByColor:kColor(0xD2FFEB) font:kGlobelMediumFont(12)];
    }
    return _topLab;
}
- (QYCLA_BUserImageView *)userImg{
    if (!_userImg) {
        _userImg = [QYCLA_BUserImageView new];
        _userImg.contentMode = UIViewContentModeScaleAspectFill;

    }
    return _userImg;
}

- (UICollectionView *)collectionView{
    if (!_collectionView) {
        UICollectionViewFlowLayout *layout = [[UICollectionViewFlowLayout alloc]init];
        layout.minimumLineSpacing = 0;
        layout.minimumInteritemSpacing = 0;
        layout.sectionInset = UIEdgeInsetsMake(0, 0, 0, 0);
        layout.itemSize = CGSizeMake(kScaleWidth(77), kScaleWidth(70));
        UICollectionView *collection = [[UICollectionView alloc]initWithFrame:CGRectMake(0, 0, kWidth, kHeight -kNavigationBarHeight ) collectionViewLayout:layout];
        collection.showsHorizontalScrollIndicator = NO;
        collection.showsVerticalScrollIndicator = NO;
        collection.backgroundColor = [UIColor clearColor];
        [collection registerClass:[QYCLA_JungleBagLogItemCell class] forCellWithReuseIdentifier:@"cell"];
        collection.userInteractionEnabled = false;

        collection.delegate = self;
        collection.dataSource = self;
        
        
        _collectionView = collection;

    }
    return _collectionView;
}



@end
