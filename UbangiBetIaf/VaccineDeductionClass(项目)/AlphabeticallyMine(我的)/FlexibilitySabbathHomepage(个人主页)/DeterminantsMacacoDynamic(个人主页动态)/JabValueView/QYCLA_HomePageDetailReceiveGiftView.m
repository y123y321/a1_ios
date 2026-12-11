
#import "QYCLA_HomePageDetailReceiveGiftView.h"
#import "QYCLA_HomePageBaseModel.h"
#import "QYCLA_CZHFileTool.h"
#import "WHC_AutoLayout.h"
#import "UIScrollView+EmptyDataSet.h"
#import "QYCLA_MessagePrivateChatDetailController.h"


@interface YZEHomePageDetailReceiveGiftCell ()

@property (nonatomic,strong) YZEHomePageBaseGiftListModel *qyParm_giftModel;

@end

@implementation YZEHomePageDetailReceiveGiftCell

- (instancetype)initWithFrame:(CGRect)frame {
    
    if (self = [super initWithFrame:frame]) {
        [self qyFunc_setUpView];
    }
    return self;
}



- (void)qyFunc_setUpView {
    
    UIImageView *qyParm_bgView = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"home_page_cell_default_bg"]];
    qyParm_bgView.contentMode = UIViewContentModeScaleAspectFit;
    [self.contentView addSubview:qyParm_bgView];
    self.qyParm_bgView = qyParm_bgView;
    
    [self.qyParm_bgView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.top.right.bottom.offset(0);
    }];
    
    UILabel *qyParm_giftNameLabel = [[UILabel alloc] init];
    qyParm_giftNameLabel.numberOfLines = 0;
    qyParm_giftNameLabel.textAlignment = NSTextAlignmentCenter;
    qyParm_giftNameLabel.textColor = kWhiteColor;
    qyParm_giftNameLabel.font = kGlobelMediumFont(10);
    [self.contentView addSubview:qyParm_giftNameLabel];
    self.qyParm_giftNameLabel = qyParm_giftNameLabel;
    [self.qyParm_giftNameLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.right.offset(0);
        make.top.offset(kScaleWidth(20));
        make.height.offset(kScaleWidth(20));
    }];
    
    UIImageView *giftImageView = [[UIImageView alloc] init];
    giftImageView.contentMode = UIViewContentModeScaleAspectFit;
    [self.contentView addSubview:giftImageView];
    self.giftImageView = giftImageView;
    [giftImageView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.width.height.offset(kScaleWidth(70));
        make.top.equalTo(qyParm_giftNameLabel.mas_bottom).offset(kScaleWidth(5));
        make.centerX.offset(0);
    }];
    
 
    
    UILabel *qyParm_countLabel = [[UILabel alloc] init];
    qyParm_countLabel.numberOfLines = 0;
    qyParm_countLabel.textAlignment = NSTextAlignmentCenter;
    qyParm_countLabel.textColor = kColor(0xFFF4BD);
    qyParm_countLabel.font = kGlobelDINABoldFont(15);
    [self.contentView addSubview:qyParm_countLabel];
    self.qyParm_countLabel = qyParm_countLabel;
    [qyParm_countLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(giftImageView.mas_bottom).offset(kScaleWidth(4));
        make.centerX.offset(0);
    }];
    
    UIView *seleteView = [[UIView alloc] init];
    seleteView.backgroundColor = [UIColor clearColor];
    [self.contentView  addSubview:seleteView];
    [seleteView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(qyParm_countLabel.mas_bottom).offset(kScaleWidth(4));
        make.centerX.offset(0);
        make.height.offset(kScaleWidth(16));
    }];
    
    UIImageView *seleteImageView = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"home_page_cell_bg"]];
    seleteImageView.userInteractionEnabled = true;
    seleteImageView.contentMode = UIViewContentModeScaleToFill;
    [self.contentView addSubview:seleteImageView];
    self.seleteImageView = seleteImageView;
    
    kWeakObj(self)
    [seleteImageView addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithActionBlock:^(id  _Nonnull sender) {
        kStrongObj(self)
        
     
        [self pushToUserId:self.qyParm_giftModel.protector.user_id];
    }]];
    [seleteImageView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.edges.equalTo(seleteView);
    }];
    
    UIImageView *avatarImg = [[UIImageView alloc] init];
    avatarImg.contentMode = UIViewContentModeScaleAspectFit;
    [seleteImageView addSubview:avatarImg];
    self.avatarImg = avatarImg;
    [avatarImg mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.offset(kScaleWidth(8));
        make.width.height.offset(kScaleWidth(12));
        make.centerY.offset(0);
    }];
    kCornerViewBorderRadius(avatarImg, kScaleWidth(6), 0, UIColor.clearColor);
    
    UILabel *qyParm_nameLabel = [[UILabel alloc] init];
    qyParm_nameLabel.numberOfLines = 0;
    qyParm_nameLabel.textAlignment = NSTextAlignmentCenter;
    qyParm_nameLabel.textColor = kColor(0x000000);
    qyParm_nameLabel.font = kGlobelRegularFont(8);
    [seleteImageView addSubview:qyParm_nameLabel];
    self.qyParm_nameLabel = qyParm_nameLabel;
    [qyParm_nameLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(avatarImg.mas_right).offset(kScaleWidth(4));
        make.top.bottom.offset(0);
        make.right.offset(-kScaleWidth(8));
        make.width.mas_lessThanOrEqualTo(kScaleWidth(50));
    }];
    

    UIView *lockView= [[UIView alloc] init];
    lockView.backgroundColor = [UIColor ls_colorWithHexString:@"000000" alpha:0.5];
    [self addSubview:lockView];
    [lockView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.center.equalTo(giftImageView);
        make.width.height.offset(kScaleWidth(64));
    }];
    kCornerViewBorderRadius(lockView, kScaleWidth(32), 0, UIColor.clearColor);
    self.lockView =lockView;
    
    UIImageView * lockImg = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"home_page_lock"]];
    [lockView addSubview:lockImg];
    [lockImg mas_makeConstraints:^(MASConstraintMaker *make) {
        make.center.offset(0);
        make.width.offset(kScaleWidth(32));
        make.height.offset(kScaleWidth(32));
    }];

    
    UIButton *qyParm_typeBtn = [[UIButton alloc]init];
    [qyParm_typeBtn.titleLabel setFont:kGlobelMediumFont(7)];
    [qyParm_typeBtn setTitleColor:kColor(0xFFFFFF) forState:UIControlStateNormal];
    [qyParm_typeBtn setBackgroundImage:[UIImage imageNamed:@"gift_tag"] forState:UIControlStateNormal];
    kCornerViewBorderRadius(qyParm_typeBtn, kScaleWidth(6), 0, kColor(0x000000));
    [self.contentView addSubview:qyParm_typeBtn];
    self.qyParm_typeBtn = qyParm_typeBtn;
    self.qyParm_typeBtn.hidden = true;
    
    [qyParm_typeBtn mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerX.offset(0);
        make.top.equalTo(seleteImageView.mas_bottom).offset(kScaleWidth(6));
        make.width.offset(kScaleWidth(22));
        make.height.offset(kScaleWidth(12));
    }];
    
}


-(void)pushToUserId:(NSString *)userId{
    if ([NSString isBlankString:userId]) {
        return;
    }
    
    QYCLA_MessagePrivateChatDetailController *qyParm_chat = nil;
    for (UIViewController *vc in [QYCLA_YZEGlobalTool getCurrentUIVC].navigationController.viewControllers) {
        if ([vc isKindOfClass:[QYCLA_MessagePrivateChatDetailController class]]) {
            QYCLA_MessagePrivateChatDetailController *chat1 = (QYCLA_MessagePrivateChatDetailController *)vc;
            if ([chat1.user_id isEqualToString:userId]) {
                qyParm_chat = chat1;
                break;
            }
        }
    }
    if (qyParm_chat) {
        [[QYCLA_YZEGlobalTool getCurrentUIVC].navigationController popToViewController:qyParm_chat animated:YES];
    } else {
        [QYCLA_YZEGlobalTool qyFunc_pushPrivateChat:userId];
    }
}

- (void)qyFunc_setCellDataWithModel:(YZEHomePageBaseGiftListModel *)qyParm_giftModel {
    
    self.qyParm_giftModel = qyParm_giftModel;
    
    
    self.qyParm_giftNameLabel.text = qyParm_giftModel.gift_log_gift_name;
    
    [self.giftImageView qyFunc_setImageWithUrl:qyParm_giftModel.gift_log_gift_logo];
    
    if (qyParm_giftModel.tag.isNotBlank && qyParm_giftModel.tag.integerValue != 0) {
        self.qyParm_typeBtn.hidden = false;
        [self setBtnColorAndTitle:qyParm_giftModel.tag.integerValue];
    }else{
        self.qyParm_typeBtn.hidden = true;
    }
    
    if (qyParm_giftModel.total_number.integerValue == 0) {
        //未点亮
        self.qyParm_countLabel.text = @"";
        self.lockView.hidden = false;
        self.avatarImg.image = kUserImage;
        self.qyParm_nameLabel.text = @"暂无守护";
        
    }else{

        //点亮
        self.qyParm_countLabel.text = [NSString stringWithFormat:@"x%@",qyParm_giftModel.total_number];
        self.lockView.hidden = true;

        if ([NSString isBlankString:qyParm_giftModel.protector.user_nickname] ) {
            self.avatarImg.image = kUserImage;
            self.qyParm_nameLabel.text = @"暂无守护";
        }else{
            [self.avatarImg qyFunc_setImageWithUrl:qyParm_giftModel.protector.user_avatar];
            self.qyParm_nameLabel.text = qyParm_giftModel.protector.user_nickname;
        }
    }

    
}


- (void)setBtnColorAndTitle:(NSInteger)index {
    NSArray *colroAr ;
    NSString *tiytl;
    switch (index) {
        case 1:{
            tiytl = @"全服";
//            colroAr = @[kColor(0x71BEFF),kColor(0x717DFF)];
        }
            break;
        case 2:{
            tiytl = @"爵位";
//            colroAr = @[kColor(0x28BD70),kColor(0x347CFF)];
        }
            break;
        case 3:{
            tiytl = @"表白";
//            colroAr = @[kPinkColor,kColor(0xE571FF)];
        }
            break;
        case 4:{
            tiytl = @"活动";
//            colroAr = @[kColor(0xF638C9),kColor(0xFE414B)];
        }
            break;
        case 5:{
            tiytl = @"稀有";
//            colroAr = @[kColor(0xFF71F7),kColor(0x9271FF)];
        }
            break;
        default:
            break;
    }
//    [self.qyParm_typeBtn setBackgroundImage:[UIImage imageWithGradualChangingColor:^(QQGradualChangingColor *graColor) {
//        graColor.type = QQGradualChangeTypeLeftToRight;
//        graColor.fromColor = colroAr[0];
//        graColor.toColor = colroAr[1];
//    } size:CGSizeMake(kScaleWidth(22), kScaleWidth(12)) cornerRadius:QQRadiusMakeSame(kScaleWidth(6))] forState:UIControlStateNormal];
    [self.qyParm_typeBtn setTitle:tiytl forState:UIControlStateNormal];
}


- (void)layoutSubviews {
    [super layoutSubviews];

}

@end


@interface QYCLA_HomePageDetailReceiveGiftView ()<UICollectionViewDataSource,DZNEmptyDataSetSource>

@property (nonatomic, weak) UILabel *titleLabel;
@property (nonatomic, weak) UILabel *qyParm_defaultLabel;
@property (nonatomic, strong) NSMutableArray *dataSourceArray;

@end

static NSString * const reuseId = @"YZEHomePageDetailReceiveGiftCell";
@implementation QYCLA_HomePageDetailReceiveGiftView

- (instancetype)init {
    
    if (self = [super init]) {
        [self qyFunc_setUpView];
    }
    return self;
}

- (void)qyFunc_setUpView {
    
    UILabel *titleLabel = [[UILabel alloc] init];
    titleLabel.text = @"礼物墙";
    titleLabel.textColor = kTitleColor222;
    titleLabel.font = kGlobelMediumFont(14);
    self.titleLabel = titleLabel;
    
    
    UILabel *qyParm_defaultLabel = [[UILabel alloc] init];
    qyParm_defaultLabel.textColor = kTitleColor666;
    qyParm_defaultLabel.font = kGlobelRegularFont(13);
    qyParm_defaultLabel.text = @"暂未收到礼物";
    qyParm_defaultLabel.textAlignment = NSTextAlignmentCenter;
    self.qyParm_defaultLabel = qyParm_defaultLabel;
    
    UICollectionViewFlowLayout *layout = [[UICollectionViewFlowLayout alloc] init];
    layout.itemSize = CGSizeMake(kScaleWidth(336/4), ITEM_HEIGHT);
    layout.minimumLineSpacing = 0;
    layout.minimumInteritemSpacing = 0;
    
    UICollectionView *collectionView = [[UICollectionView alloc] initWithFrame:CGRectZero collectionViewLayout:layout];
    collectionView.dataSource = self;
    collectionView.backgroundColor = kColor(0xffffff);
    [collectionView registerClass:[YZEHomePageDetailReceiveGiftCell class] forCellWithReuseIdentifier:reuseId];
    [collectionView qyFunc_contentInsetAdjustmentBehavior];
    collectionView .emptyDataSetSource = self;
    [self addSubview:collectionView];
    self.qyParm_colletionView = collectionView;
    
    
    [collectionView whc_AutoSize:0 top:0 right:0 bottom:0];
    

    
}

- (void)qyFunc_setViewDataWithModel:(QYCLA_HomePageBaseModel *)qyParm_baseModel {
    

    
    [self.dataSourceArray removeAllObjects];
    
    NSArray *list = qyParm_baseModel.gift_list;

    if (list.count > 0) {
        
 
        [self.dataSourceArray addObjectsFromArray:list];
        
        [self.qyParm_colletionView reloadData];
    } else {
    }
    
}

- (NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section {
    return self.dataSourceArray.count;
}

- (UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath {
    
    YZEHomePageDetailReceiveGiftCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:reuseId forIndexPath:indexPath];
    YZEHomePageBaseGiftListModel *model = self.dataSourceArray[indexPath.row];
    
    [cell qyFunc_setCellDataWithModel:model];
    
    return cell;
}

- (UIImage *)imageForEmptyDataSet:(UIScrollView *)scrollView{
    return kListImage;
}
- (NSAttributedString *)titleForEmptyDataSet:(UIScrollView *)scrollView{
    NSString *text = @"啊哦，怎么还没收到礼物鸭";
    NSMutableAttributedString *string = [[NSMutableAttributedString alloc] initWithString:text];
    string.yy_color = kTitleColor999;
    string.yy_font = kGlobelRegularFont(14);
    return string;
}

- (CGFloat)verticalOffsetForEmptyDataSet:(UIScrollView *)scrollView{
    return -50;
}

- (void)layoutSubviews {
    [super layoutSubviews];
    

    
    
    
}

- (NSMutableArray *)dataSourceArray {
    
    if (!_dataSourceArray) {
        _dataSourceArray = [NSMutableArray array];
    }
    return _dataSourceArray;
    
}


@end
