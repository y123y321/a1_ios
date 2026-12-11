
#define MVP_AVATAR_WIDTH_HEIGHT  kScaleWidth(55)
#define OTHER_AVATAR_WIDTH_HEIGHT  kScaleWidth(50)



#import "QYCLA_BattleResultView.h"
#import "QYCLA_VoiceRoomBaseModel.h"

@interface YZEBattleResultCell : UICollectionViewCell
@property (nonatomic, copy) NSString *qyParm_result_flg;
@property (nonatomic, weak) UIImageView *qyParm_avatarImageView;
@property (nonatomic, weak) UILabel *qyParm_nickNameLabel;

@end

@implementation YZEBattleResultCell

- (instancetype)initWithFrame:(CGRect)frame {
    
    if (self = [super initWithFrame:frame]) {
        
        UIImageView *qyParm_avatarImageView = [[UIImageView alloc] init];
        qyParm_avatarImageView.contentMode = UIViewContentModeScaleAspectFill;
        qyParm_avatarImageView.layer.cornerRadius = OTHER_AVATAR_WIDTH_HEIGHT * 0.5;
        qyParm_avatarImageView.layer.masksToBounds = YES;
        qyParm_avatarImageView.layer.borderWidth = 1;
        [self.contentView addSubview:qyParm_avatarImageView];
        self.qyParm_avatarImageView = qyParm_avatarImageView;
        
        UILabel *qyParm_nickNameLabel = [[UILabel alloc] init];
        qyParm_nickNameLabel.textAlignment = NSTextAlignmentCenter;
        qyParm_nickNameLabel.font = kGlobelRegularFont(12);
        qyParm_nickNameLabel.textColor = kTitleColor666;
        [self.contentView addSubview:qyParm_nickNameLabel];
        self.qyParm_nickNameLabel = qyParm_nickNameLabel;
        
        
    }
    return self;
}

- (void)qyFunc_setCellDataWithModel:(YZEVoiceRoomBaseRoomSeatModel *)model {
    
    if ([self.qyParm_result_flg isEqualToString:kHMD("red")]) {

        self.qyParm_avatarImageView.layer.borderColor = kColor(0xFF2089).CGColor;
    } else {
        self.qyParm_avatarImageView.layer.borderColor = kColor(0x28B6FF).CGColor;
    }
    
    if (model.user_id.isNotBlank && ![model.user_id isEqualToString:@"0"]) {




        
        self.qyParm_nickNameLabel.text = model.user_nickname;
        
        [self.qyParm_avatarImageView qyFunc_setImageWithUrl:model.user_avatar];
        
    } else {
     
        self.qyParm_nickNameLabel.text = [NSString stringWithFormat:@"%@麦", model.room_seat_number];
        
        [self.qyParm_avatarImageView qyFunc_setImageWithUrl:model.user_avatar];
    }
}


- (void)layoutSubviews {
    [super layoutSubviews];
    
    
    CGFloat avatarImageViewH = OTHER_AVATAR_WIDTH_HEIGHT;
    CGFloat margin = kScaleWidth(11);
    CGFloat nicknameLabelH = kScaleWidth(13);
    
    
    CGFloat avatarImageViewW = OTHER_AVATAR_WIDTH_HEIGHT;
    CGFloat avatarImageViewX = (self.width - avatarImageViewW) * 0.5;
    CGFloat avatarImageViewY = (self.height - avatarImageViewH - margin - nicknameLabelH) * 0.5;
    self.qyParm_avatarImageView.frame = CGRectMake(avatarImageViewX, avatarImageViewY, avatarImageViewW, avatarImageViewH);
    
    
    CGFloat nickNameLabelX = 0;
    CGFloat nickNameLabelY = self.qyParm_avatarImageView.bottom + margin;
    CGFloat nickNameLabelW = self.width - nickNameLabelX * 2;
    self.qyParm_nickNameLabel.frame = CGRectMake(nickNameLabelX, nickNameLabelY, nickNameLabelW, nicknameLabelH);
    
}

@end

@interface QYCLA_BattleResultView ()<UICollectionViewDataSource, UIGestureRecognizerDelegate>

@property (nonatomic, weak) UIView *containerView;
@property (nonatomic, weak) UIImageView *qyParm_backgroundImageView;
@property (nonatomic, weak) UIButton *qyParm_closeButton;
@property (nonatomic, weak) QYCLA_BUserImageView *qyParm_avatarImageView;
@property (nonatomic, weak) UILabel *qyParm_nickNameLabel;
@property (nonatomic, weak) UIImageView *qyParm_mvpImageView;
@property (nonatomic, weak) UICollectionView *collectionView;
@property (nonatomic, strong) NSDictionary *qyParm_resultData;
@property (nonatomic, copy) NSString *qyParm_result_flg;
@property (nonatomic, strong) NSMutableArray *qyParm_otherArray;
@end

@implementation QYCLA_BattleResultView
static NSString * const reuseId = @"YZEBattleResultCell";
- (instancetype)initWithFrame:(CGRect)frame qyParm_resultData:(nonnull NSDictionary *)qyParm_resultData {
    
    if (self = [super initWithFrame:frame]) {
        
        self.qyParm_resultData = qyParm_resultData;
        
        self.qyParm_result_flg = [qyParm_resultData valueForKey:kHMD("result_flg")];

        
        [self qyFunc_addGesture];
        
        [self qyFunc_setUpView];
        
        [self qyFunc_setData];
        
        [self qyFunc_showView];
        
    }
    return self;
}

- (void)qyFunc_addGesture {
    
    kWeakObj(self);
    UITapGestureRecognizer *tap = [[UITapGestureRecognizer alloc] initWithActionBlock:^(id  _Nonnull sender) {
        kStrongObj(self);
        [self qyFunc_hideView];
    }];
    tap.delegate = self;
    [self addGestureRecognizer:tap];
}

-(BOOL)gestureRecognizer:(UIGestureRecognizer *)gestureRecognizer shouldReceiveTouch:(UITouch *)touch{
    
    if ([touch.view isDescendantOfView:self.containerView]) {
        
        return NO;
    }
    
    return YES;
}

- (void)qyFunc_setUpView {
    

    UIView *containerView = [[UIView alloc] init];
    containerView.backgroundColor = [UIColor clearColor];
    [self addSubview:containerView];
    self.containerView = containerView;
    
    UIImageView *qyParm_backgroundImageView = [[UIImageView alloc] init];
    [containerView addSubview:qyParm_backgroundImageView];
    self.qyParm_backgroundImageView = qyParm_backgroundImageView;
    
    UIButton *qyParm_closeButton = [[UIButton alloc] init];
    [qyParm_closeButton setImage:[QYCLA_Image qyFunc_imageNamed:@"white_close"] forState:UIControlStateNormal];

    [qyParm_closeButton addTarget:self action:@selector(qyFunc_hideView) forControlEvents:UIControlEventTouchUpInside];
    [containerView addSubview:qyParm_closeButton];
    self.qyParm_closeButton = qyParm_closeButton;
    
    if ([self.qyParm_result_flg isEqualToString:kHMD("red")] || [self.qyParm_result_flg isEqualToString:kHMD("blue")]) {

        
        
        
        QYCLA_BUserImageView *qyParm_avatarImageView = [[QYCLA_BUserImageView alloc] init];
        qyParm_avatarImageView.contentMode = UIViewContentModeScaleAspectFill;
        [containerView addSubview:qyParm_avatarImageView];
        self.qyParm_avatarImageView = qyParm_avatarImageView;
        
        UIImageView *qyParm_mvpImageView = [[UIImageView alloc] init];
        qyParm_mvpImageView.image = [QYCLA_Image qyFunc_imageNamed:kHMD("battle_mvp_icon")];

        [containerView addSubview:qyParm_mvpImageView];
        self.qyParm_mvpImageView = qyParm_mvpImageView;
        
        UILabel *qyParm_nickNameLabel = [[UILabel alloc] init];
        qyParm_nickNameLabel.textAlignment = NSTextAlignmentCenter;
        qyParm_nickNameLabel.font = kGlobelRegularFont(12);
        qyParm_nickNameLabel.textColor = kTitleColor666;
        [containerView addSubview:qyParm_nickNameLabel];
        self.qyParm_nickNameLabel = qyParm_nickNameLabel;
        
        UICollectionViewFlowLayout *layout = [[UICollectionViewFlowLayout alloc] init];
        layout.itemSize = CGSizeMake(kScaleWidth(90), kScaleWidth(80));
        layout.minimumInteritemSpacing = kScaleWidth(0);
        
        layout.sectionInset = UIEdgeInsetsMake(0, kScaleWidth(15), 0, kScaleWidth(15));
   
        
        
        UICollectionView *collectionView = [[UICollectionView alloc] initWithFrame:CGRectZero collectionViewLayout:layout];
        collectionView.dataSource = self;
        collectionView.backgroundColor = [UIColor clearColor];
        [collectionView registerClass:[YZEBattleResultCell class] forCellWithReuseIdentifier:reuseId];
        [containerView addSubview:collectionView];
        self.collectionView = collectionView;

    }
}

- (void)qyFunc_setData {
    
    if ([self.qyParm_result_flg isEqualToString:kHMD("red")] || [self.qyParm_result_flg isEqualToString:kHMD("blue")]) {

        
        self.qyParm_backgroundImageView.image = [QYCLA_Image qyFunc_imageNamed:kHMD("battle_result_other")];

        
        if ([self.qyParm_resultData valueForKey:kHMD("success_team")]) {

            
            NSArray *array = [self.qyParm_resultData valueForKey:kHMD("success_team")];

            
            
            for (NSInteger i = 0; i < array.count; i++) {
                
                YZEVoiceRoomBaseRoomSeatModel *model = [YZEVoiceRoomBaseRoomSeatModel qyFunc_modelWithJson:array[i]];
                
                if (i == 0) {
                    
                    if (model.user_id.isNotBlank && ![model.user_id isEqualToString:@"0"]) {




                        
                        self.qyParm_nickNameLabel.text = model.user_nickname;
                        
                        [self.qyParm_avatarImageView qyFunc_setImageWithUrl:model.user_avatar];
                        
                    } else {
                     
                        self.qyParm_nickNameLabel.text = [NSString stringWithFormat:@"%@麦", model.room_seat_number];
                        
                        [self.qyParm_avatarImageView qyFunc_setImageWithUrl:model.user_avatar];
                    }
                    
                } else {
                    [self.qyParm_otherArray addObject:model];
                }
                
            }
            
            [self.collectionView reloadData];
            
        }
    } else {
        
        self.qyParm_backgroundImageView.image = [QYCLA_Image qyFunc_imageNamed:kHMD("battle_result_draw")];

    }
}

- (NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section {
    return self.qyParm_otherArray.count;
}

- (UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath {
    
    YZEBattleResultCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:reuseId forIndexPath:indexPath];
    
    cell.qyParm_result_flg = self.qyParm_result_flg;
    
    [cell qyFunc_setCellDataWithModel:self.qyParm_otherArray[indexPath.row]];
    
    return cell;
    
}

- (void)qyFunc_showView {
   
    self.containerView.alpha = 0;
    self.backgroundColor = [UIColor clearColor];
    [UIView animateWithDuration:0.3 animations:^{
        self.containerView.alpha = 1;
    }];

    
}


- (void)qyFunc_hideView {
   
    
    [UIView animateWithDuration:0.3 animations:^{
        self.containerView.alpha = 0;
        self.backgroundColor = [UIColor clearColor];
    } completion:^(BOOL finished) {
        [self removeFromSuperview];
    }];
}

- (NSMutableArray *)qyParm_otherArray {
    
    if (!_qyParm_otherArray) {
        _qyParm_otherArray = [NSMutableArray array];
    }
    return _qyParm_otherArray;
}


- (void)layoutSubviews {
    [super layoutSubviews];
    

    CGFloat containerViewH = kScaleWidth(241);
    
    if ([self.qyParm_result_flg isEqualToString:kHMD("red")] || [self.qyParm_result_flg isEqualToString:kHMD("blue")]) {

        
       containerViewH = kScaleWidth(287);
        
    }
    CGFloat containerViewY = (self.height - containerViewH) * 0.5 - 32;
    CGFloat containerViewW = kScaleWidth(309);
    CGFloat containerViewX = (self.width - containerViewW) * 0.5;
    self.containerView.frame = CGRectMake(containerViewX, containerViewY, containerViewW, containerViewH);
    
    
    CGFloat closeButtonW = kScaleWidth(22);
    CGFloat closeButtonH = kScaleWidth(22);
    CGFloat closeButtonX = containerViewW - closeButtonW;
    CGFloat closeButtonY = 0;
    self.qyParm_closeButton.frame = CGRectMake(closeButtonX, closeButtonY, closeButtonW, closeButtonH);
    
    self.qyParm_backgroundImageView.frame = self.containerView.bounds;
    
    if ([self.qyParm_result_flg isEqualToString:kHMD("red")] || [self.qyParm_result_flg isEqualToString:kHMD("blue")]) {

        
        
        
        CGFloat mvpImageViewY = kScaleWidth(60);
        CGFloat mvpImageViewW = kScaleWidth(63);
        CGFloat mvpImageViewH = kScaleWidth(80);
        CGFloat mvpImageViewX = (containerViewW - mvpImageViewW) * 0.5;
        self.qyParm_mvpImageView.frame = CGRectMake(mvpImageViewX, mvpImageViewY, mvpImageViewW, mvpImageViewH);
        
        
        CGFloat avatarImageViewH = MVP_AVATAR_WIDTH_HEIGHT;
        CGFloat margin = kScaleWidth(13);
        CGFloat nicknameLabelH = kScaleWidth(13);
        
        
        CGFloat avatarImageViewW = MVP_AVATAR_WIDTH_HEIGHT;
        CGFloat avatarImageViewX = (containerViewW - avatarImageViewW) * 0.5;
        CGFloat avatarImageViewY = mvpImageViewY + (mvpImageViewH - avatarImageViewH) * 0.5;
        self.qyParm_avatarImageView.frame = CGRectMake(avatarImageViewX, avatarImageViewY, avatarImageViewW, avatarImageViewH);
        [self.qyParm_avatarImageView qyFunc_cornerAllCornersWithCornerRadius:avatarImageViewH * 0.5];
        
        
        CGFloat nickNameLabelX = 0;
        CGFloat nickNameLabelY = self.qyParm_avatarImageView.bottom + margin;
        CGFloat nickNameLabelW = containerViewW - nickNameLabelX * 2;
        self.qyParm_nickNameLabel.frame = CGRectMake(nickNameLabelX, nickNameLabelY, nickNameLabelW, nicknameLabelH);
        
        
        CGFloat collectionViewX = 0;
        CGFloat collectionViewY = self.qyParm_nickNameLabel.bottom + kScaleWidth(23);
        CGFloat collectionViewW = containerViewW - collectionViewX * 2;
        CGFloat collectionViewH = kScaleWidth(80);
        self.collectionView.frame = CGRectMake(collectionViewX, collectionViewY, collectionViewW, collectionViewH);
        
        
    }
    
    
    
}

@end
