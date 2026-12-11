
#import "QYCLA_LiveEditBgView.h"
#import "QYCLA_GlobalSingletonModel.h"
#import "WHC_AutoLayout.h"
#import "QYCLA_RoomSettingModel.h"


@interface QYCLA_LiveEditBgCell ()

@property (nonatomic, strong) UILabel *qyParm_nameLab;
@property (nonatomic, strong) UIButton *qyParm_subtitleBtn;

@end

@implementation QYCLA_LiveEditBgCell



- (void)setDataModel:(QYCLA_RoomSettingBackgroundModel *)model{

    self.qyParm_subtitleBtn.contentMode = UIViewContentModeScaleAspectFill;
    [self.qyParm_subtitleBtn sd_setBackgroundImageWithURL:[NSURL URLWithString:model.room_background_url] forState:UIControlStateNormal];
    self.qyParm_nameLab.text = model.room_background_name;

    self.qyParm_subtitleBtn.layer.borderWidth = 0;
    
    if ([model.selected isEqualToString:@"Y"]) {
        self.qyParm_subtitleBtn.layer.borderWidth = 1.5;
    }
    
}

- (instancetype)initWithFrame:(CGRect)frame{
    self = [super initWithFrame:frame];
    if (self) {
        [self.contentView setBackgroundColor:[UIColor clearColor]];

        [self setupView];
    }
    return self;
}





- (void)setupView {
    UIButton *but = [UIButton new];
    but.userInteractionEnabled = false;
    self.qyParm_subtitleBtn = but;
    //    [but addTarget:self action:@selector(clickBg:) forControlEvents:UIControlEventTouchUpInside];
    [self.contentView addSubview:but];
    UILabel *lab = [UILabel newLabByColor:kWhiteColor font:kGlobelRegularFont(12)];
    self.qyParm_nameLab = lab;
    [but addSubview:lab];
    lab.textAlignment = NSTextAlignmentCenter;
    lab.backgroundColor = kRGBColor(0x000000, 0.5);
    lab.whc_LeftSpace(0).whc_RightSpace(0).whc_BottomSpace(0);
//    [UIColor whiteColor]
    kCornerViewBorderRadius(but, kScaleWidth(12), 0, kThemeColor);
    but.whc_CenterX(0).whc_CenterY(0).whc_Size(kScaleWidth(74),kScaleWidth(95));
    
    
}





@end





@interface QYCLA_LiveEditBgView()<UICollectionViewDelegate,UICollectionViewDataSource>

@property(nonatomic, strong) NSArray *bgArray;

@end

@implementation QYCLA_LiveEditBgView

- (NSArray *)bgArray{
    if (!_bgArray) {
        NSString *json = [[NSUserDefaults standardUserDefaults] objectForKey:kHMD("k_live_bg_UD")];

        NSArray <QYCLA_RoomSettingBackgroundModel *>*bgModelArr = [NSArray yy_modelArrayWithClass:[QYCLA_RoomSettingBackgroundModel class] json:json];
        _bgArray = bgModelArr;
    }
    return _bgArray;
}

- (void)qyFunc_setUpView {
    [super qyFunc_setUpView];
    [self qyFunc_setTitle:@"直播背景"];
    
    [self.qyParm_closeButton setImage:nil forState:UIControlStateNormal];
    [self.qyParm_closeButton setTitle:@"取消" forState:UIControlStateNormal];
    [self.qyParm_closeButton setTitleColor:kTitleColor999 forState:UIControlStateNormal];
    [self.qyParm_closeButton.titleLabel setFont:kGlobelRegularFont(14)];

    UIButton *saveBtn = [UIButton new];
    [saveBtn setTitle:@"确定" forState:UIControlStateNormal];
    [saveBtn setTitleColor:kThemeColor forState:UIControlStateNormal];
    [saveBtn.titleLabel setFont:kGlobelRegularFont(14)];
    [self.containerView addSubview:saveBtn];
    saveBtn.whc_SizeEqualView(self.qyParm_closeButton).whc_RightSpace(kMargin16).whc_CenterYToView(0, self.titleLabel);
    [saveBtn addTarget:self action:@selector(touchSave) forControlEvents:UIControlEventTouchUpInside];
    
    CGFloat containerViewX = 0;
    CGFloat containerViewY = self.height;
    CGFloat containerViewW = self.width - containerViewX * 2;
    CGFloat containerViewH = kScaleWidth(185) + kSafeAreaBottomHeight;
    self.containerView.frame = CGRectMake(containerViewX, containerViewY, containerViewW, containerViewH);
    self.containerView.backgroundColor = [UIColor whiteColor];
    

    NSArray <QYCLA_RoomSettingBackgroundModel *>*bgModelArr = self.bgArray;

//    UIScrollView *scrollVie2 = [UIScrollView new];


    
    UICollectionViewFlowLayout *layout = [[UICollectionViewFlowLayout alloc]init];
    layout.minimumLineSpacing = 0;
    layout.minimumInteritemSpacing = 0;
    layout.sectionInset = UIEdgeInsetsMake(0, 0, 0, 0);
    layout.itemSize = CGSizeMake(kScaleWidth(82),kScaleWidth(100));
    layout.scrollDirection = UICollectionViewScrollDirectionHorizontal;
    UICollectionView *collection = [[UICollectionView alloc]initWithFrame:CGRectMake(0, 0, kWidth, kHeight -kNavigationBarHeight ) collectionViewLayout:layout];
    collection.showsHorizontalScrollIndicator = NO;
    collection.showsVerticalScrollIndicator = NO;
    [collection registerClass:[QYCLA_LiveEditBgCell class] forCellWithReuseIdentifier:@"QYCLA_LiveEditBgCell"];

    collection.contentInset = UIEdgeInsetsMake(0, 25, 0, 25);
    collection.delegate = self;
    collection.dataSource = self;
    collection.backgroundColor = [UIColor clearColor];
    collection.tag = 9999;

    
    [self.containerView insertSubview:collection belowSubview:self.shadowView];
//    collection.whc_TopSpaceToView(kScaleWidth(16), but4).whc_LeftSpace(0).whc_RightSpace(0).whc_Height(kScaleWidth(100));

//    scrollVie2.showsHorizontalScrollIndicator = false;
//    [scrollVie2 setContentSize:CGSizeMake(kScaleWidth(82*bgModelArr.count)+50, kScaleWidth(100))];
    
    
//    self.qyParm_roomBgBtnArr = qyParm_bgArr;
    self.contentView = collection;
    
}

- (void)touchSave {    
    if (self.qyParm_clickSure) {
        self.qyParm_clickSure(self.qyParm_parm);
    }
    [self qyFunc_hideView];
}


- (void)setReqParm:(NSString *)qyParm_parm{
    self.qyParm_parm = qyParm_parm;

    NSInteger index = 0;
    for (int i =0; i<self.bgArray.count; i++) {
        QYCLA_RoomSettingBackgroundModel *model = self.bgArray[i];
        if ([model.room_background_id isEqualToString:qyParm_parm]) {
            index  = i;
            break;
        }
    }
//    UIButton *first = self.qyParm_roomBgBtnArr[index];
//    [self clickBg:first];
    
    [self clickBg:index];

}


- (void)layoutSubviews {
    [super layoutSubviews];
    
    CGFloat closeButtonW = kScaleWidth(55);
    CGFloat closeButtonH = kScaleWidth(33);
    CGFloat closeButtonX = kMargin16;
    CGFloat closeButtonY = (self.titleLabel.height - closeButtonH) * 0.5 + self.titleLabel.mj_y;
    self.qyParm_closeButton.frame = CGRectMake(closeButtonX, closeButtonY, closeButtonW, closeButtonH);

    
    CGFloat webX = kMargin16;
    CGFloat webY = TITLE_HEIGHT + kScaleWidth(5);
    CGFloat webH = self.containerView.height - kSafeAreaBottomHeight - TITLE_HEIGHT - kScaleWidth(25);
    CGFloat webW = self.containerView.width - webX * 2;
    self.contentView.frame = CGRectMake(webX, webY, webW, webH);
}


- (void)clickBg:(NSInteger)index {
//    for (UIButton *but in self.qyParm_roomBgBtnArr) {
//        but.layer.borderWidth = 0;
//    }
//    sender.layer.borderWidth = 1.5;
//    self.qyParm_parm = @(sender.tag + 1).stringValue;
    
    
    NSArray <QYCLA_RoomSettingBackgroundModel *>*bgModelArr = self.bgArray;
    self.qyParm_parm = bgModelArr[index].room_background_id;

}


- (NSInteger)numberOfSectionsInCollectionView:(UICollectionView *)collectionView {
    return 1;
}

- (NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section {
    return self.bgArray.count;
}

- (UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath {
    
    QYCLA_LiveEditBgCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:@"QYCLA_LiveEditBgCell" forIndexPath:indexPath];
    
    [cell setDataModel:self.bgArray[indexPath.row]];
    
    return cell;
}

- (void)collectionView:(UICollectionView *)collectionView didSelectItemAtIndexPath:(NSIndexPath *)indexPath{
    
    for (int i = 0; i <self.bgArray.count; i++) {
        QYCLA_RoomSettingBackgroundModel *model = self.bgArray[i];
        model.selected = @"N";
    }

    QYCLA_RoomSettingBackgroundModel *model = self.bgArray[indexPath.row];
    model.selected = @"Y";
    [collectionView reloadData];
    [self clickBg:indexPath.row];

}


@end




