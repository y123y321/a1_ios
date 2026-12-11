

#import "QYCLA_HS_DecorationMalListController.h"
#import "QYCLA_HS_DecorationMallCell.h"
#import "QYCLA_IntegralDecorationBaseModel.h"


@implementation QYCLA_HS_DecorationMalListBottomView

-(instancetype)initWithFrame:(CGRect)frame{
    if (self = [super initWithFrame:frame]) {
        [self configUI];
    }
    return self;
}

-(void)configUI{
    self.backgroundColor = kWhiteColor;
    [self addSubview:self.image_coin];
    [self addSubview:self.label_price];
    [self addSubview:self.confirmButton];
    
    [self.image_coin mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.offset(kScaleWidth(16.0));
        make.centerY.equalTo(self);
        make.width.height.offset(kScaleWidth(16.0));
    }];
    
    [self.label_price mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.offset(kScaleWidth(36.0));
        make.centerY.equalTo(self);
    }];
    
    [self.confirmButton mas_makeConstraints:^(MASConstraintMaker *make) {
        make.right.offset(-kScaleWidth(16.0));
        make.centerY.equalTo(self);
        make.width.offset(kScaleWidth(92.0));
        make.height.offset(kScaleWidth(40.0));
    }];
    
}

-(void)setNumberModel:(QYCLA_NumberBaseModel *)numberModel{
    
    self.label_price.attributedText = [[NSAttributedString alloc] initWithString:[numberModel.special_number_coin.isNotBlank?numberModel.special_number_coin:numberModel.party_license_coin stringByAppendingString:kCoinName] attributes:@{NSForegroundColorAttributeName:kThemeColor,NSFontAttributeName:kGlobelMediumFont(14.0)}];
    self.image_coin.image = [QYCLA_Image qyFunc_imageNamed:kHMD("coin_icon")];
    self.image_coin.hidden = NO;
}

-(void)setModel:(QYCLA_DecorationBaseModel *)model{
    _model = model;
    BOOL isHideCoinImage = NO;
    NSString *priceStr = @"";

    NSString *dateStr = @"";

    
    
    if ([model.ornament_buy_category isEqualToString:kHMD("score")]) {


        
        self.image_coin.image = [QYCLA_Image qyFunc_imageNamed:kHMD("sweet_talk_integral")];
        priceStr = [model.ornament_sale_score stringByAppendingString:@"积分"];
    } else if ([model.ornament_buy_category isEqualToString:kHMD("coin")]){ 

        self.image_coin.image = [QYCLA_Image qyFunc_imageNamed:kHMD("coin_icon")];
        priceStr = [model.ornament_sale_coin stringByAppendingString:kCoinName];
        
    }else{
        isHideCoinImage = YES;
    }
    
    if ([model.ornament_effective_day integerValue] < 0) {
        dateStr = @"(永久)";
        
    } else {
        dateStr = [NSString stringWithFormat:@"(%@天)", model.ornament_effective_day];
    }
    
    if (isHideCoinImage) {
        self.image_coin.hidden = YES;
        self.confirmButton.hidden = NO;
        
        NSString *str = @"";

        if ([model.ornament_buy_category isEqualToString:kHMD("activity")]) {

            str = @"活动限定";
        }else if ([model.ornament_buy_category isEqualToString:kHMD("nobility")]){

            str = @"爵位获得";
        }else if ([model.ornament_buy_category isEqualToString:kHMD("gift")]){

            str = @"周星获得";
        }else if ([model.ornament_buy_category isEqualToString:kHMD("official_limited")]){

            str = @"官方限定";
        }
        
        self.label_price.attributedText = [[NSMutableAttributedString alloc] initWithString:str attributes:@{NSForegroundColorAttributeName : kTitleColor222, NSFontAttributeName : kGlobelMediumFont(14.0)}];
    }else{
        self.image_coin.hidden = NO;
        self.confirmButton.hidden = NO;
        NSMutableAttributedString *att = [NSMutableAttributedString new];
        [att appendAttributedString:[[NSMutableAttributedString alloc] initWithString:priceStr attributes:@{NSForegroundColorAttributeName : kThemeColor, NSFontAttributeName : kGlobelMediumFont(14.0)}]];
        [att appendAttributedString:[[NSMutableAttributedString alloc] initWithString:dateStr attributes:@{NSForegroundColorAttributeName : kTitleColor999, NSFontAttributeName : kGlobelMediumFont(14.0)}] ];
        self.label_price.attributedText = att;
    }
    
    
    
}

-(UIImageView *)image_coin{
    if (!_image_coin) {
        _image_coin = [UIImageView new];
    }
    return _image_coin;
}
    
-(UILabel *)label_price{
    if (!_label_price) {
        _label_price = [UILabel newLabByColor:kTitleColor999 font:kGlobelMediumFont(12.0)];
    }
    return _label_price;
}

- (UIButton *)confirmButton{
    if (!_confirmButton) {
        _confirmButton = [UIButton newBtnByPram:kWhiteColor font:kGlobelMediumFont(14.0) title:@"购买"];
//        _confirmButton.backgroundColor = kThemeColor;
        _confirmButton.size = CGSizeMake(kScaleWidth(92.0), kScaleWidth(40.0));
        [_confirmButton setBackgroundImage:[UIImage backGradualImageBySize:_confirmButton.size] forState:UIControlStateNormal];
        [_confirmButton qyFunc_cornerAllCornersWithCornerRadius:20.0];
        MJWeakSelf
        [_confirmButton addBlockForControlEvents:UIControlEventTouchUpInside block:^(id  _Nonnull sender) {
            if (weakSelf.confirmButtonBlock){
                weakSelf.confirmButtonBlock();
            }
        }];
    }
    return _confirmButton;
}


@end


@implementation QYCLA_HS_DecorationMalListController

- (void)viewDidLoad {
    [super viewDidLoad];
    [self configUI];
    self.page = 1;
    [self requestData];
}

-(void)configUI{
    [self.view addSubview:self.collectionView];
    [self.collectionView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.right.top.equalTo(self.view);
        make.bottom.offset(-kSafeAreaBottomHeight - kScaleWidth(72.0));
    }];
    
    [self.view addSubview:self.bottomView];
    [self.bottomView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.right.bottom.equalTo(self.view);
        make.top.equalTo(self.collectionView.mas_bottom);
    }];
}

-(void)requestData{
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    switch (self.cate) {
        case HSDecorationCateAvatar:
            parameters[@"category"] = kHMD("avatar_frame");



            break;
        case HSDecorationCateLightWave:
            parameters[@"category"] = kHMD("sound_wave");



            break;
        case HSDecorationCateEntrance:
            parameters[@"category"] = kHMD("entrance_effects");



            break;
        case HSDecorationCateRide:
            parameters[@"category"] = kHMD("mount");



            break;
        case HSDecorationCateBubble:
            parameters[@"category"] = kHMD("bubble");



            break;
        case HSDecorationCateMainPage:
            parameters[@"category"] = kHMD("profile_effects");



            break;
        case HSDecorationCateTitle:
            parameters[@"category"] = kHMD("title");

            break;
        case HSDecorationCateHold:
            parameters[@"category"] = kHMD("host_seat");

            break;
        case HSDecorationCateScore:
            parameters[@"category"] = kHMD("score");

            parameters[kHMD("buy_category")] = kHMD("score");

            break;
        default:
            break;
    }
    

    parameters[kHMD("all_buy_category")] = @"Y";

    parameters[kHMD("pagesize")] = @20;

    parameters[@"page"] = @(self.page);

    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("ornament/ornament/list") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {
        
        NSDictionary *data = [responseObject valueForKey:@"d"];


        NSArray *list = [data valueForKey:@"list"];

        
        NSArray <QYCLA_DecorationBaseModel *>*dataArr = [NSArray yy_modelArrayWithClass:[QYCLA_DecorationBaseModel class] json:[list yy_modelToJSONString]];
        if (self.page == 1) {
            self.dataArray = [[NSMutableArray alloc] initWithArray:dataArr];
            if (self.dataArray.count) {
                self.dataArray.firstObject.isSelect = YES;
                self.bottomView.model = self.dataArray.firstObject;
            }
        }else{
            [self.dataArray addObjectsFromArray:dataArr];
        }
        
        [self.collectionView reloadData];
        if (self.dataArray.count > 0) {
            self.collectionView.backgroundView = nil;
        }else{
            self.collectionView.backgroundView = self.emptyView;
        }
        
    } qyFiaHandler:^(NSError * _Nonnull error) {
    } qyParm_endRefresh:^{
        [self.collectionView.mj_footer endRefreshing];
    } showLoading:NO];
}


- (UIView *)listView{
    return self.view;
}


-(void)buttomViewConfirmButtonAction {
    if (self.dataArray.count == 0) {
        return;
    }
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    QYCLA_DecorationBaseModel *model = self.dataArray[self.selectIndex];
    parameters[kHMD("ornament_id")] = model.ornament_id;

    @weakify(self);
    [QYCLA_CommonRequestManager qyFunc_buyDecorationWithParameters:parameters qySucHandler:^(BOOL needUpdate){
        @strongify(self);
        NSString *cateStr;
        switch (self.cate) {
            case HSDecorationCateBubble:
                cateStr = @"炫彩气泡购买成功！";
                break;
            case HSDecorationCateMainPage:
                cateStr = @"主页特效购买成功！";
                break;
            case HSDecorationCateHold:
                cateStr = @"主持头饰购买成功！";
                break;
            case HSDecorationCateRide:
                cateStr = @"座驾购买成功！";
                break;
            case HSDecorationCateScore:
                cateStr = @"积分兑换成功！";
                break;
            case HSDecorationCateTitle:
                cateStr = @"头衔购买成功！";
                break;
            case HSDecorationCateAvatar:
                cateStr = @"个性头饰购买成功！";
                break;
            case HSDecorationCateEntrance:
                cateStr = @"入场特效购买成功！";
                break;
            case HSDecorationCateRoomNum:
                cateStr = @"房间靓号购买成功！";
                break;
            case HSDecorationCateLightWave:
                cateStr = @"发言光波购买成功！";
                break;
            case HSDecorationCatePersonalNum:
                cateStr = @"个人靓号购买成功！";
                break;
            default:
                break;
        }
        [Toast showTipsViewWithString:cateStr];
    }];
}

-(NSString *)getEmptyText{
    return @"哎呀，一个装饰都没有哦～";
}



- (CGSize)collectionView:(UICollectionView *)collectionView layout:(UICollectionViewLayout *)collectionViewLayout sizeForItemAtIndexPath:(NSIndexPath *)indexPath{
    if (self.cate == HSDecorationCateEntrance || self.cate == HSDecorationCateHold) {
        return CGSizeMake((kWidth - kScaleWidth(12 * 2 + 7)) / 2.0 - 0.001, kScaleWidth(162));
    }else{
        return CGSizeMake((kWidth - kScaleWidth(12 * 2 + 7)) / 2.0 - 0.001, kScaleWidth(172));
    }
}

- (NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section {
    return self.dataArray.count;
}

- (UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath {
    QYCLA_HS_DecorationMallCell *cell;
    cell = [collectionView dequeueReusableCellWithReuseIdentifier:kDecorationMallCellIdentifier forIndexPath:indexPath];
    cell.model = self.dataArray[indexPath.row];
    cell.cate = self.cate;
    
    return cell;
}

-(void)collectionView:(UICollectionView *)collectionView didSelectItemAtIndexPath:(NSIndexPath *)indexPath{
    
    if (self.selectIndex == indexPath.row) {
        return;
    }
    
    QYCLA_DecorationBaseModel *model = [self.dataArray objectAtIndex:self.selectIndex];
    model.isSelect = NO;
    [self.dataArray replaceObjectAtIndex:self.selectIndex withObject:model];
    
    QYCLA_DecorationBaseModel *currentModel = self.dataArray[indexPath.row];
    currentModel.isSelect = YES;
    [self.dataArray replaceObjectAtIndex:indexPath.row withObject:currentModel];
    
    
    NSIndexPath *deIndexPath = [NSIndexPath indexPathForRow:self.selectIndex inSection:0];
    [self.collectionView reloadItemsAtIndexPaths:@[deIndexPath, indexPath]];
    self.selectIndex = indexPath.row;
    
    self.bottomView.model = currentModel;
    if (_delegate && [_delegate respondsToSelector:@selector(didSelectItem:category:)]) {
        [_delegate didSelectItem:currentModel category:currentModel.cate];
    }
}

-(UICollectionView *)collectionView{
    if (!_collectionView) {
        UICollectionViewFlowLayout *layout = [[UICollectionViewFlowLayout alloc] init];
        layout.itemSize = CGSizeMake((kWidth - kScaleWidth(12 * 2 + 7)) / 2.0 - 0.001, kScaleWidth(172));
        layout.minimumInteritemSpacing = kScaleWidth(7);
        layout.minimumLineSpacing = kScaleWidth(16);
        layout.sectionInset = UIEdgeInsetsMake(kScaleWidth(14), kScaleWidth(12), kScaleWidth(14), kScaleWidth(12.0));
        
        
        UICollectionView *collectionView = [[UICollectionView alloc] initWithFrame:CGRectZero collectionViewLayout:layout];
        collectionView.contentInset = UIEdgeInsetsMake(0, 0, kSafeAreaBottomHeight + kScaleWidth(10), 0);
        collectionView.dataSource = self;
        collectionView.delegate = self;
        collectionView.backgroundColor = kBackgroundColor;
        [collectionView qyFunc_contentInsetAdjustmentBehavior];
        [collectionView registerClass:[QYCLA_HS_DecorationMallCell class] forCellWithReuseIdentifier:kDecorationMallCellIdentifier];
        MJWeakSelf
        collectionView.mj_footer = [MJRefreshAutoFooter footerWithRefreshingBlock:^{
            weakSelf.page++;
            [weakSelf requestData];
        }];
        _collectionView = collectionView;
    }
    return _collectionView;
}

-(QYCLA_HS_DecorationMalListBottomView *)bottomView{
    if (!_bottomView) {
        _bottomView = [QYCLA_HS_DecorationMalListBottomView new];
        MJWeakSelf
        [_bottomView setConfirmButtonBlock:^{
            [weakSelf buttomViewConfirmButtonAction];
        }];
    }
    return _bottomView;
}

-(NSMutableArray<QYCLA_DecorationBaseModel *> *)dataArray{
    if (!_dataArray) {
        _dataArray = [NSMutableArray array];
    }
    return _dataArray;
}

-(UIView *)emptyView{
    if (!_emptyView) {
        _emptyView = [[UIView alloc] initWithFrame:CGRectMake(0.0, 0.0, kWidth, kHeight - kScaleWidth(30.0) - kScaleWidth(186.0) - kNavigationBarHeight)];
        _emptyView.backgroundColor = kBackgroundColor;
        
        UIImageView *image_empty = [UIImageView new];
        image_empty.image = kListImage;
        image_empty.contentMode = UIViewContentModeScaleAspectFit;
        
        UILabel *label_empty = [UILabel newLabByColor:kTitleColor999 font:kGlobelRegularFont(14.0)];
        label_empty.numberOfLines = 2;
        label_empty.textAlignment = NSTextAlignmentCenter;
        label_empty.text = [self getEmptyText];
        
        [_emptyView addSubview:image_empty];
        [_emptyView addSubview:label_empty];
        
        [image_empty mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.equalTo(_emptyView).offset(kScaleWidth(120.0));
            make.centerX.equalTo(_emptyView);
            make.width.offset(kScaleWidth(140));
            make.height.offset(kScaleWidth(140));
        }];
        
        [label_empty mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.equalTo(image_empty.mas_bottom).offset(kScaleWidth(12.0));
            make.centerX.equalTo(_emptyView);
        }];
    }
    return _emptyView;;
}

@end
