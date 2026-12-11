
#define AVATAR_WIDTH_HEIGHT   kScaleWidth(32)

#import "QYCLA_VoiceRoomSendGiftListView.h"
#import "WHC_AutoLayout.h"
#import "QYCLA_GradientButton.h"
#import "QYCLA_GradientLabel.h"

@interface YZEVoiceRoomSendGiftListCell : UICollectionViewCell

@property (nonatomic, weak) QYCLA_BUserImageView *qyParm_avatarImageView;

@property (nonatomic, weak) QYCLA_GradientLabel *redBtn;
@property (nonatomic, weak) QYCLA_GradientLabel *blueBtn;
@property (nonatomic, weak) QYCLA_GradientLabel *yellorBtn;

@property (nonatomic, copy) NSString *qyParm_game;
@property (nonatomic, weak) UIImageView *qyParm_selectImageView;

@end

@implementation YZEVoiceRoomSendGiftListCell

- (instancetype)initWithFrame:(CGRect)frame {
    
    if (self = [super initWithFrame:frame]) {
        
//        UIImageView *selec = [UIImageView qyFunc_markImageByName:kHMD("gif_header_select")];
        
        UIImageView *selec = [[UIImageView alloc] init];
        selec.backgroundColor = [UIColor clearColor];
        selec.layer.cornerRadius = kScaleWidth(34) * 0.5;
        selec.layer.masksToBounds = YES;
        selec.layer.borderColor = kColor(0xA08DF7).CGColor;
        selec.layer.borderWidth = kScaleWidth(1);
        self.qyParm_selectImageView = selec;

        QYCLA_BUserImageView *qyParm_avatarImageView = [[QYCLA_BUserImageView alloc] init];
        qyParm_avatarImageView.contentMode = UIViewContentModeScaleAspectFill;
        qyParm_avatarImageView.layer.cornerRadius = AVATAR_WIDTH_HEIGHT * 0.5;
        qyParm_avatarImageView.layer.masksToBounds = YES;
        self.qyParm_avatarImageView = qyParm_avatarImageView;
        
        
        QYCLA_GradientLabel *redBtn = [[QYCLA_GradientLabel alloc] init];
        redBtn.textColor = kWhiteColor;
        redBtn.font = kGlobelSemiboldFont(8);
        redBtn.layer.cornerRadius = kScaleWidth(6);
        redBtn.layer.masksToBounds = true;
        redBtn.textAlignment = NSTextAlignmentCenter;
        redBtn.qyParm_gradientType = YZEGradientTypeLeftToRight;
        redBtn.layer.borderColor = kRGBColor(0xFFFFFF, 0.5).CGColor;
        redBtn.layer.borderWidth = kScaleWidth(0.5);
        redBtn.qyParm_gradientColorArrays = @[kColor(0xF969F3),kColor(0xFE62AA)]; //粉红
        redBtn.text = @"主持";

        
        QYCLA_GradientLabel *blueBtn = [[QYCLA_GradientLabel alloc] init];
        blueBtn.textColor = kWhiteColor;
        blueBtn.font = kGlobelSemiboldFont(8);
        blueBtn.layer.cornerRadius = kScaleWidth(6);
        blueBtn.layer.masksToBounds = true;
        blueBtn.textAlignment = NSTextAlignmentCenter;
        blueBtn.qyParm_gradientType = YZEGradientTypeLeftToRight;
        blueBtn.qyParm_gradientColorArrays = @[kColor(0x4B4786),kColor(0x362D7D)]; //蓝色

        blueBtn.layer.borderColor = kRGBColor(0x9B96D1, 1).CGColor;
        blueBtn.layer.borderWidth = kScaleWidth(0.5);

        QYCLA_GradientLabel *yellorBtn = [[QYCLA_GradientLabel alloc] init];
        yellorBtn.textColor = kWhiteColor;
        yellorBtn.font = kGlobelSemiboldFont(8);
        yellorBtn.layer.cornerRadius = kScaleWidth(6);
        yellorBtn.layer.masksToBounds = true;
        yellorBtn.textAlignment = NSTextAlignmentCenter;
        yellorBtn.qyParm_gradientType = YZEGradientTypeLeftToRight;
        yellorBtn.qyParm_gradientColorArrays = @[kColor(0xF3C937),kColor(0xEDAC35)]; //黄色
        yellorBtn.layer.borderColor = kRGBColor(0xFFFFFF, 0.15).CGColor;
        yellorBtn.layer.borderWidth = kScaleWidth(0.5);

        self.redBtn = redBtn;
        self.blueBtn = blueBtn;
        self.yellorBtn = yellorBtn;
        self.redBtn.hidden = true;
        self.yellorBtn.hidden = true;
        
        [self.contentView addSubview:selec];
        [self.contentView addSubview:qyParm_avatarImageView];
        [self.contentView addSubview:redBtn];
        [self.contentView addSubview:blueBtn];
        [self.contentView addSubview:yellorBtn];

        
        self.qyParm_avatarImageView.whc_Size(AVATAR_WIDTH_HEIGHT, AVATAR_WIDTH_HEIGHT).whc_Center(0, 0);
        selec.whc_Size(kScaleWidth(35), kScaleWidth(35)).whc_Center(0, 0);
        
        redBtn.whc_CenterXToView(0, selec).whc_BottomSpace(kScaleWidth(6)).whc_Size(kScaleWidth(32), kScaleWidth(12));
        blueBtn.whc_CenterXToView(0, selec).whc_BottomSpace(kScaleWidth(6)).whc_Size(kScaleWidth(12), kScaleWidth(12));
        yellorBtn.whc_CenterXToView(0, selec).whc_BottomSpace(kScaleWidth(6)).whc_Size(kScaleWidth(12), kScaleWidth(12));

    }
    return self;
    
}

- (void)qyFunc_setCellDataWithModel:(YZEVoiceRoomSendGiftListModel *)model {

 
    self.redBtn.hidden = true;
    self.yellorBtn.hidden = true;
    self.blueBtn.hidden = true;
    
    self.qyParm_avatarImageView.hidden = false;
    [self.qyParm_avatarImageView qyFunc_setImageWithUrl:model.user_avatar];
    
    
    if (model.isSelect == YES) {
        self.qyParm_selectImageView.hidden = NO;
    } else {
        self.qyParm_selectImageView.hidden = YES;
    }
    if (model.isSelect) {
        self.yellorBtn.hidden = false;
    } else {
        self.blueBtn.hidden = false;
    }
    
    NSInteger seat_number = model.seat_number.intValue;
    if (self.qyParm_game.isNotBlank) {
        seat_number+=1;
        self.yellorBtn.text = [NSString stringWithFormat:@"%ld", seat_number];
        self.blueBtn.text = [NSString stringWithFormat:@"%ld", seat_number];
    } else {
        if ([model.seat_number isEqualToString:@"0"]) {
            self.yellorBtn.hidden = true;
            self.blueBtn.hidden = true;
            self.redBtn.hidden = false;
        } else {
            self.yellorBtn.text = [NSString stringWithFormat:@"%ld", seat_number];
            self.blueBtn.text = [NSString stringWithFormat:@"%ld", seat_number];
        }
    }
    
   
}

- (void)layoutSubviews {
    [super layoutSubviews];
}
@end


@interface QYCLA_VoiceRoomSendGiftListView ()<UICollectionViewDataSource, UICollectionViewDelegate>

@property (nonatomic, weak) UICollectionView *collectionView;
@property (nonatomic, weak) CALayer *qyParm_lineLayer;
@property (nonatomic, strong) QYCLA_VoiceRoomBaseModel *qyParm_baseModel;
@property (nonatomic, copy) NSString *qyParm_selectUserId;

@property (nonatomic, weak) QYCLA_GradientButton * allBtn;
@property (nonatomic, assign) BOOL qyParm_isFirstTime;
@end
static NSString * const reuseId = @"YZEVoiceRoomSendGiftListCell";
@implementation QYCLA_VoiceRoomSendGiftListView

- (instancetype)init {
    
    if (self = [super init]) {
        
        self.qyParm_isFirstTime = YES;
        
        [self qyFunc_setUpView];
        
        [self qyFunc_addRouter];
        
    }
    return self;
}


- (void)qyFunc_addRouter {
    
    kWeakObj(self);
    [QYCLA_MGJRouter registerURLPattern:qyParm_MCORoomUpdateGiftListRouter toHandler:^(NSDictionary *routerParameters) {
        kStrongObj(self);
        
        
        [self qyFunc_setViewDataWithModel:self.qyParm_baseModel];
    }];
    
}

-(void)allClick{
    self.allBtn.selected = !self.allBtn.selected;
    //特殊场景的用途 defaultOneUserId
    NSString *defaultOneUserId = @"";
    
    if (self.allBtn.selected){
        
        //特殊场景的用途
        NSMutableArray *defalutSeleteArray = [NSMutableArray array];
        for (YZEVoiceRoomSendGiftListModel *model in self.dataSourceArray) {
            if (model.isSelect == YES) {
                [defalutSeleteArray addObject:model.user_id];
            }
        }
        if (defalutSeleteArray.count == 1) {
            defaultOneUserId = defalutSeleteArray.firstObject;
        }
        
        //上面是记录特殊场景
        NSMutableArray *temple = [NSMutableArray array];
        for (YZEVoiceRoomSendGiftListModel *model in self.dataSourceArray) {
            model.isSelect = YES;
            [temple addObject:model.user_id];
        }
        self.qyParm_selectUserId = [temple componentsJoinedByString:@","];
        self.allBtn.qyParm_gradientColorArrays = @[kThemeColor2, kThemeColor3];
        
    }else{
        defaultOneUserId = @"";
        self.qyParm_selectUserId = @"";
        self.allBtn.qyParm_gradientColorArrays = @[kColor(0x393559), kColor(0x393559)];
        for (YZEVoiceRoomSendGiftListModel *model in self.dataSourceArray) {
            model.isSelect = NO;
        }
    }
    NSLog(@"%@",self.dataSourceArray.yy_modelDescription);

    [self.collectionView reloadData];
    
    //这个地方用来宝箱的判断 必须要点击那个人userid
    [self qyFunc_sendDelegateWithOneSeleteUserId:defaultOneUserId isAllBtnClick:true];
    
}
- (void)qyFunc_setUpView {
    
    QYCLA_GradientButton *allBtn = [[QYCLA_GradientButton alloc] init];
    allBtn.qyParm_gradientType = YZEGradientTypeLeftToRight;
    allBtn.qyParm_gradientColorArrays = @[kColor(0x393559), kColor(0x393559)];
    [allBtn setTitle:@"全麦" forState:UIControlStateNormal];
    [allBtn setTitle:@"全麦" forState:UIControlStateSelected];
    [allBtn setTitleColor:[kWhiteColor colorWithAlphaComponent:0.7] forState:UIControlStateNormal];
    [allBtn setTitleColor:kWhiteColor forState:UIControlStateSelected];
    
    allBtn.titleLabel.font = kGlobelMediumFont(12);
    allBtn.layer.cornerRadius = kScaleWidth(15);
    allBtn.layer.masksToBounds = true;
    [allBtn addTarget:self action:@selector(allClick) forControlEvents:UIControlEventTouchUpInside];
    [self addSubview:allBtn];
    
    self.allBtn = allBtn;
    [allBtn mas_makeConstraints:^(MASConstraintMaker *make) {
        make.width.offset(kScaleWidth(48));
        make.height.offset(kScaleWidth(30));
        make.left.offset(kScaleWidth(11));
        make.centerY.offset(0);
    }];
    
    UICollectionViewFlowLayout *layout = [[UICollectionViewFlowLayout alloc] init];
    layout.scrollDirection = UICollectionViewScrollDirectionHorizontal;
    layout.itemSize = CGSizeMake(kScaleWidth(50), LIST_VIEW_HEIGHT);
    layout.minimumLineSpacing = kScaleWidth(3);
    layout.sectionInset = UIEdgeInsetsMake(0, kScaleWidth(2), 0, kScaleWidth(8));
    
    UICollectionView *collectionView = [[UICollectionView alloc] initWithFrame:CGRectZero collectionViewLayout:layout];
    collectionView.dataSource = self;
    collectionView.delegate = self;
    collectionView.backgroundColor = [UIColor clearColor];
    [collectionView registerClass:[YZEVoiceRoomSendGiftListCell class] forCellWithReuseIdentifier:reuseId];
    [self addSubview:collectionView];
    self.collectionView = collectionView;
    [self.collectionView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(allBtn.mas_right);
        make.right.offset(kScaleWidth(2));
        make.top.bottom.equalTo(self);
    }];
    
}


- (void)qyFunc_setViewDataWithModel:(QYCLA_VoiceRoomBaseModel *)qyParm_baseModel {
    self.qyParm_baseModel = qyParm_baseModel;
    [self.dataSourceArray removeAllObjects];
    
    NSArray *list = qyParm_baseModel.room_seat;
    NSArray *qyParm_selectArray = [self.qyParm_selectUserId componentsSeparatedByString:@","];
    
    BOOL qyParm_isNotExist = YES;
    for (YZEVoiceRoomBaseRoomSeatModel *qyParm_seatModel in list) {
        if (![qyParm_seatModel.user_id isEqualToString:@"0"] && ![[QYCLA_UserDefaults qyFunc_getUserModel].user_id isEqualToString:qyParm_seatModel.user_id]) {
            
            YZEVoiceRoomSendGiftListModel *model = [[YZEVoiceRoomSendGiftListModel alloc] init];
            model.seat_number = qyParm_seatModel.room_seat_number;
            model.user_avatar = qyParm_seatModel.user_avatar;
            model.user_id = qyParm_seatModel.user_id;
            if ([qyParm_seatModel.room_seat_number isEqualToString:@"0"]) {
                model.qyParm_userType = YZEVoiceRoomSendUserHost;
            } else {
                model.qyParm_userType = YZEVoiceRoomSendUserNoraml;
            }
            for (NSString *qyParm_selectUserId in qyParm_selectArray) {
                if ([qyParm_seatModel.user_id isEqualToString:qyParm_selectUserId]) {
                    model.isSelect = YES;
                    qyParm_isNotExist = NO;
                }
            }
            [self.dataSourceArray addObject:model];
        }
    }

    //判断主持
    if ([qyParm_baseModel.room_category isEqualToString:qyParm_MCORoomTagLive] && !qyParm_baseModel.is_MyLive) {
        BOOL qyParm_haveHost = false;
        for (YZEVoiceRoomSendGiftListModel *model in self.dataSourceArray) {
            if (model.qyParm_userType == YZEVoiceRoomSendUserHost) {
                qyParm_haveHost = true;
                break;
            }
        }
        if (!qyParm_haveHost) {
            YZEVoiceRoomSendGiftListModel *model = [[YZEVoiceRoomSendGiftListModel alloc] init];
            model.seat_number = @"0";
            model.user_avatar = qyParm_baseModel.room_owner_info.user_avatar;
            model.user_id = qyParm_baseModel.room_owner_info.user_id;
            model.qyParm_userType = YZEVoiceRoomSendUserHost;
            [self.dataSourceArray insertObject:model atIndex:0];
        }
    }

    //需要更新一下 qyParm_selectUserId
    NSMutableArray *temple = [NSMutableArray array];
    for (YZEVoiceRoomSendGiftListModel *model in self.dataSourceArray) {
        if (model.isSelect == YES) {
            [temple addObject:model.user_id];
        }
    }
    self.qyParm_selectUserId = [temple componentsJoinedByString:@","];
    if ((self.dataSourceArray.count == 0) || (qyParm_isNotExist == YES && ![self.qyParm_selectUserId isEqualToString:@"0"])) {
        self.allBtn.selected = false;
        self.allBtn.qyParm_gradientColorArrays = @[kColor(0x393559), kColor(0x393559)];
        self.qyParm_selectUserId = @"";
    }

    //判断是否是全选
    [self updateSeleteAllBtn];
    [self.collectionView reloadData];
    
    //这个地方用来宝箱的判断 必须要点击那个人userid
    NSString *userId = @"";
    if (temple.count == 1) {
        userId = temple.firstObject;
    }
    //一定要刷新外面的状态
    [self qyFunc_sendDelegateWithOneSeleteUserId:userId isAllBtnClick:false];

}



- (void)qyFunc_updateSelectUserID:(NSString *)user_id{
    
    self.qyParm_selectUserId = user_id;
    if (self.dataSourceArray.count == 0) {
        return;
    }

    if ([user_id isEqualToString:@"0"]) {
        NSMutableArray *temple = [NSMutableArray array];
        for (YZEVoiceRoomSendGiftListModel *model in self.dataSourceArray) {
            if ([model.user_id isEqualToString:@"0"]) {
                continue;
            }
            [temple addObject:model.user_id];
        }
        self.qyParm_selectUserId = [temple componentsJoinedByString:@","];
    }
    
    NSArray *qyParm_selectArray = [self.qyParm_selectUserId componentsSeparatedByString:@","];
    for (YZEVoiceRoomSendGiftListModel *model in self.dataSourceArray) {
        model.isSelect = false;
        for (NSString *qyParm_selectUserId in qyParm_selectArray) {
            if ([model.user_id isEqualToString:qyParm_selectUserId]) {
                model.isSelect = YES;
            }
        }
    }

    [self.collectionView reloadData];
    //全选按钮提示
    [self updateSeleteAllBtn];
}

-(void)updateSeleteAllBtn{
    //判断是否是全选
    BOOL qyParm_isAll = true;
    for (int i = 0; i<self.dataSourceArray.count; i++) {
        YZEVoiceRoomSendGiftListModel *model = self.dataSourceArray[i];
        if (model.isSelect == false) {
            qyParm_isAll = false;
            break;
        }
    }
    if (qyParm_isAll) {
        self.allBtn.selected = true;
        self.allBtn.qyParm_gradientColorArrays = @[kThemeColor2, kThemeColor3];
    }else{
        self.allBtn.selected = false;
        self.allBtn.qyParm_gradientColorArrays = @[kColor(0x393559), kColor(0x393559)];
    }
}
- (NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section {
    return self.dataSourceArray.count;
}

- (UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath {
    
    YZEVoiceRoomSendGiftListCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:reuseId forIndexPath:indexPath];
    cell.qyParm_game = self.qyParm_isMusicGame;
    
    YZEVoiceRoomSendGiftListModel *model = self.dataSourceArray[indexPath.item];
    
    [cell qyFunc_setCellDataWithModel:model];
    
    return cell;
}

- (void)collectionView:(UICollectionView *)collectionView didSelectItemAtIndexPath:(NSIndexPath *)indexPath {
    
    NSInteger count = self.dataSourceArray.count;
    
    if (count == 0) {
        [Toast showTipsViewWithString:@"麦上没有可赠送礼物的用户~"];
        return;
    }
    
    YZEVoiceRoomSendGiftListModel *selectModel = self.dataSourceArray[indexPath.item];
    selectModel.isSelect = !selectModel.isSelect;
    
    NSMutableArray *temple = [NSMutableArray array];
    for (YZEVoiceRoomSendGiftListModel *model in self.dataSourceArray) {
        if (model.isSelect == YES) {
            [temple addObject:model.user_id];
        }
    }
    self.qyParm_selectUserId = [temple componentsJoinedByString:@","];
    [self.collectionView reloadData];
    
    //判断是否是全选
    [self updateSeleteAllBtn];
    [self qyFunc_sendDelegateWithOneSeleteUserId:selectModel.user_id isAllBtnClick:false];
    
}

//用户点击那个人的userId  isAllBtnClick是否点击过全选按钮
- (void)qyFunc_sendDelegateWithOneSeleteUserId:(NSString *)userId isAllBtnClick:(BOOL)isAllBtnClick {
    
    if (self.delegate && [self.delegate respondsToSelector:@selector(qyFunc_listViewDidSelectOneUserWithUser_id:allUser_id:isAllBtnClick:)]) {
        [self.delegate qyFunc_listViewDidSelectOneUserWithUser_id:userId allUser_id:self.qyParm_selectUserId isAllBtnClick:isAllBtnClick];
    }
    
}

- (NSMutableArray *)dataSourceArray {
    
    if (!_dataSourceArray) {
        _dataSourceArray = [NSMutableArray array];
    }
    return _dataSourceArray;
}



@end



