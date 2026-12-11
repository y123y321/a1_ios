
#import "QYCLA_PrivateChatOrderView.h"
#import "WHC_AutoLayout.h"
#import "QYCLA_PrivateChatDetailBaseModel.h"


@interface YZEPrivateChatOrderCell : UICollectionViewCell

@property (nonatomic, weak) UILabel *qyParm_orderStatusLab;

@property (nonatomic, weak) UIButton *qyParm_orderButton;
@property (nonatomic, weak) UIImageView *qyParm_detailImg;
@property (nonatomic, weak) UILabel *qyParm_contnetLab;

@end

@implementation YZEPrivateChatOrderCell

- (instancetype)initWithFrame:(CGRect)frame{
    if (self = [super initWithFrame:frame]) {
        [self setupUI];
    }
    return self;
}
- (void)setupUI{
    UIImageView *qyParm_img = [[UIImageView alloc]initWithImage:[QYCLA_Image qyFunc_imageNamed:kHMD("about_us_logo")]];

    [self.contentView addSubview:qyParm_img];
    self.qyParm_detailImg = qyParm_img;
    UILabel *lab = [UILabel new];
    lab.numberOfLines = 2;
    [self.contentView addSubview:lab];
    self.qyParm_contnetLab = lab;
    UILabel *lab2 = [UILabel new];
    [lab2 setFont:kGlobelMediumFont(12)];
    [lab2 setTextColor:kColor(0xFF8B8D)];
    [self.contentView addSubview:lab2];
    self.qyParm_orderStatusLab = lab2;
    UIButton *but = [[UIButton alloc]init];
    [but setTitleColor:kColor(0xFFFFFF) forState:UIControlStateNormal];
    [but.titleLabel setFont:kGlobelMediumFont(12)];
    [but setBackgroundColor:kThemeColor];
    [but setTitle:@"购买陪伴" forState:UIControlStateNormal];
    [self.contentView addSubview:but];
    self.qyParm_orderButton = but;

    
    self.qyParm_detailImg.whc_CenterY(0).whc_LeftSpace(kScaleWidth(12)).whc_Size(kScaleWidth(48), kScaleWidth(48));
    self.qyParm_detailImg.layer.cornerRadius = kScaleWidth(6);
    self.qyParm_detailImg.layer.masksToBounds = true;
    self.qyParm_orderButton.whc_RightSpace(kMargin15).whc_CenterY(0).whc_Size(kScaleWidth(76), kScaleWidth(26));
    
    self.qyParm_contnetLab.whc_LeftSpaceToView(kScaleWidth(12), self.qyParm_detailImg).whc_RightSpaceToView(5, self.qyParm_orderButton).whc_CenterY(0).whc_HeightEqualView(self.qyParm_detailImg);
    
    self.qyParm_orderStatusLab.whc_RightSpace(kMargin15).whc_CenterY(0).whc_WidthAuto();
    

    [but qyFunc_cornerAllCornersWithCornerRadius:kScaleWidth(14)];
    
    MJWeakSelf
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.02 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        weakSelf.contentView.layer.borderWidth = 1;
        weakSelf.contentView.layer.borderColor = [UIColor colorWithRed:244/255.0 green:245/255.0 blue:250/255.0 alpha:1.0].CGColor;
        weakSelf.contentView.layer.backgroundColor = [UIColor colorWithRed:255/255.0 green:255/255.0 blue:255/255.0 alpha:1.0].CGColor;
        weakSelf.contentView.layer.cornerRadius = 6;
        weakSelf.contentView.layer.shadowColor = [UIColor colorWithRed:43/255.0 green:39/255.0 blue:58/255.0 alpha:0.02].CGColor;
        weakSelf.contentView.layer.shadowOffset = CGSizeMake(0,0);
        weakSelf.contentView.layer.shadowOpacity = 1;
        weakSelf.contentView.layer.shadowRadius = 4;
    });
}


@end


@interface QYCLA_PrivateChatOrderView ()<UICollectionViewDelegate,UICollectionViewDataSource,UICollectionViewDelegateFlowLayout>
@property (strong, nonatomic) UICollectionView *collectionView;

@end

@implementation QYCLA_PrivateChatOrderView

- (instancetype)init {
    if (self = [super init]) {
        [self addSubview:self.collectionView];
        [self.collectionView whc_AutoSize:0 top:0 right:0 bottom:0];
    }
    return self;
}


- (UICollectionView *)collectionView{
    if (!_collectionView) {
        
        UICollectionViewFlowLayout *layout = [[UICollectionViewFlowLayout alloc] init];
        layout.itemSize = CGSizeMake(kScaleWidth(276), kScaleWidth(72));
        layout.minimumLineSpacing = kScaleWidth(12);
        layout.minimumInteritemSpacing = 0;
        layout.scrollDirection = UICollectionViewScrollDirectionHorizontal;

        UICollectionView *collectionView = [[UICollectionView alloc] initWithFrame:CGRectZero collectionViewLayout:layout];
        collectionView.dataSource = self;
        collectionView.delegate = self;
        collectionView.showsHorizontalScrollIndicator = false;
        collectionView.backgroundColor = [UIColor clearColor];
        [collectionView registerClass:[YZEPrivateChatOrderCell class] forCellWithReuseIdentifier:kHMD("YZEPrivateChatOrderCell")];

        _collectionView = collectionView;
    }
    return _collectionView;
}
- (CGSize)collectionView:(UICollectionView *)collectionView layout:(UICollectionViewLayout *)collectionViewLayout sizeForItemAtIndexPath:(NSIndexPath *)indexPath{
    if (self.qyParm_skillArr.count == 1) {
        return CGSizeMake(kScaleWidth(343), kScaleWidth(72));
    }
    return CGSizeMake(kScaleWidth(276), kScaleWidth(72));
}

- (NSInteger)numberOfSectionsInCollectionView:(UICollectionView *)collectionView{
    return 1;
}
- (NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section{
    return self.qyParm_skillArr.count;;
}

- (UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath{
    YZEPrivateChatOrderCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:kHMD("YZEPrivateChatOrderCell") forIndexPath:indexPath];

    YZEHomePageBaseSkillListModel *model = self.qyParm_skillArr[indexPath.row];
    
    
    [cell.qyParm_detailImg qyFunc_setImageWithUrl:model.skill_detail_img];
    
    NSMutableAttributedString *attr = [QYCLA_YZEGlobalTool qyFunc_markString:model.skill_name color:kTitleColor222 font:kGlobelMediumFont(14)];

    [attr appendAttributedString:[QYCLA_YZEGlobalTool qyFunc_markString:kstrForMat(@"\n", model.technician_coin&&model.technician_coin.isNotBlank?model.technician_coin:model.order_single_coin) color:kRedColor font:kGlobelMediumFont(20)]];



    [attr yy_appendString:@" "];



    [attr appendAttributedString:[QYCLA_YZEGlobalTool qyFunc_markString:kstrForMat(kCoinNameTechnician, @"起") color:kTitleColor999 font:kGlobelRegularFont(12)]];

    [cell.qyParm_contnetLab setAttributedText:attr];
    cell.qyParm_orderButton.tag = indexPath.row;
    [cell.qyParm_orderButton addTarget:self action:@selector(btnClick:) forControlEvents:UIControlEventTouchUpInside];
    if (!model.order_id.isNotBlank || [model.order_id isEqualToString:@"0"]) {


        [cell.qyParm_orderButton setTitle:@"购买陪伴" forState:UIControlStateNormal];
    }else{
        switch (model.order_status.intValue) {
            case 1:
                [cell.qyParm_orderButton setTitle:@"待接单" forState:UIControlStateNormal];
                break;
            case 2:
                [cell.qyParm_orderButton setTitle:@"待陪伴" forState:UIControlStateNormal];
                break;
            case 3:
                [cell.qyParm_orderButton setTitle:@"陪伴中" forState:UIControlStateNormal];
                break;
            case 4:
                [cell.qyParm_orderButton setTitle:@"待确认" forState:UIControlStateNormal];
                break;
            default:
                break;
        }
    }
    
    return cell;
}


- (void)collectionView:(UICollectionView *)collectionView didSelectItemAtIndexPath:(NSIndexPath *)indexPath {
    if (self.qyParm_detailClickBlock) {
        self.qyParm_detailClickBlock(indexPath.row);
    }
}

- (void)setQyParm_skillArr:(NSArray *)qyParm_skillArr{
    _qyParm_skillArr = qyParm_skillArr;
    [self.collectionView reloadData];
}



- (void)qyFunc_setUpView {
}

- (void)btnClick:(UIButton *)sender {
    if (self.clickBlock) {
        self.clickBlock(sender);
    }
}




- (void)setViewData:(YZEHomePageBaseSkillListModel *)model{


//            case OrderStatus_Conduct://进行中

}

@end
