
#import "QYCLA_EidtAlbumBottomView.h"

@interface QYCLA_EidtAlbumBottomView ()
@property (nonatomic, weak) YYLabel *qyParm_tipsLabel;
@property (nonatomic, weak) UIButton *addButton;
@property (nonatomic, weak) UIButton *qyParm_deleteButton;

@end

@implementation QYCLA_EidtAlbumBottomView

- (instancetype)init {
    
    if (self = [super init]) {
        [self qyFunc_setUpView];
    }
    return self;
}

- (void)qyFunc_setUpView {
    
    YYLabel *qyParm_tipsLabel = [[YYLabel alloc] init];
    [self addSubview:qyParm_tipsLabel];
    self.qyParm_tipsLabel = qyParm_tipsLabel;
    
    NSMutableAttributedString *qyParm_tips = [[NSMutableAttributedString alloc] initWithString:@"官方提醒：\n图片涉黄将审核不通过或将被删除，严重者将冻结账号。"];
    qyParm_tips.yy_lineSpacing = kScaleWidth(10);
    qyParm_tips.yy_color = kTitleColor999;
    qyParm_tips.yy_font = kGlobelRegularFont(12);
    
    YYTextLayout *tipslayout = [YYTextLayout layoutWithContainer:[YYTextContainer containerWithSize:CGSizeMake(kScaleWidth(323), MAXFLOAT) insets:UIEdgeInsetsMake(1, 0, 0, 0)] text:qyParm_tips];
    
    qyParm_tipsLabel.textLayout = tipslayout;
    qyParm_tipsLabel.size = tipslayout.textBoundingSize;
    
    
    
    UIButton *addButton = [[UIButton alloc] init];
    [addButton setTitle:@"上传照片" forState:UIControlStateNormal];
    [addButton setTitleColor:kColor(0xffffff) forState:UIControlStateNormal];
    [addButton addTarget:self action:@selector(qyFunc_addPhoto) forControlEvents:UIControlEventTouchUpInside];
    addButton.titleLabel.font = kGlobelMediumFont(14);
    addButton.backgroundColor = kThemeColor;
    [self addSubview:addButton];
    self.addButton = addButton;;
    
    
    UIButton *qyParm_deleteButton = [[UIButton alloc] init];
    [qyParm_deleteButton setTitle:@"删除" forState:UIControlStateNormal];
    [qyParm_deleteButton setTitleColor:kColor(0xffffff) forState:UIControlStateNormal];
    [qyParm_deleteButton addTarget:self action:@selector(qyFunc_deletePhoto) forControlEvents:UIControlEventTouchUpInside];
    qyParm_deleteButton.titleLabel.font = kGlobelMediumFont(14);
    qyParm_deleteButton.backgroundColor = kColor(0xDDDDDD);
    [self addSubview:qyParm_deleteButton];
    self.qyParm_deleteButton = qyParm_deleteButton;;
    
    [self qyFunc_updateBottomWithStatus:NO];
    
    [self qyFunc_updateBottomDeleteStatus:NO];
    
    [self qyFunc_updateBottomAddStatus:YES];
}

- (void)qyFunc_updateBottomWithStatus:(BOOL)is_edit {
    
    self.addButton.hidden = is_edit;
    
    self.qyParm_deleteButton.hidden = !is_edit;
    
}

- (void)qyFunc_updateBottomDeleteStatus:(BOOL)canDelete {
    
    if (canDelete) {
        self.qyParm_deleteButton.backgroundColor = kThemeColor;
        self.qyParm_deleteButton.enabled = YES;
    } else {
        self.qyParm_deleteButton.backgroundColor = kColor(0xDDDDDD);
        self.qyParm_deleteButton.enabled = NO;
    }
    
}

- (void)qyFunc_updateBottomAddStatus:(BOOL)qyParm_canAdd {
    
    if (qyParm_canAdd) {
        self.addButton.backgroundColor = kThemeColor;
       
    } else {
        self.addButton.backgroundColor = kColor(0xDDDDDD);
    }
    
}

- (void)qyFunc_addPhoto {
    
    if (self.delegate && [self.delegate respondsToSelector:@selector(qyFunc_didTouchToAddPhotoWithBottomView:)]) {
        [self.delegate qyFunc_didTouchToAddPhotoWithBottomView:self];
    }
    
}

- (void)qyFunc_deletePhoto {
    
    if (self.delegate && [self.delegate respondsToSelector:@selector(qyFunc_didTouchToDeletePhotoWithBottomView:)]) {
        [self.delegate qyFunc_didTouchToDeletePhotoWithBottomView:self];
    }
}


- (void)layoutSubviews {
    [super layoutSubviews];
    
    CGFloat addButtonW = kScaleWidth(150);
    CGFloat addButtonH = kScaleWidth(44);
    CGFloat addButtonX = (self.width - addButtonW) * 0.5;
    CGFloat addButtonY = self.height - addButtonH - kScaleWidth(50);
    self.addButton.frame = CGRectMake(addButtonX, addButtonY, addButtonW, addButtonH);
    [self.addButton qyFunc_cornerAllCornersWithCornerRadius:addButtonH * 0.5];
    
    self.qyParm_deleteButton.frame = self.addButton.frame;
    [self.qyParm_deleteButton qyFunc_cornerAllCornersWithCornerRadius:addButtonH * 0.5];
    
    
    self.qyParm_tipsLabel.left = kScaleWidth(23);
    self.qyParm_tipsLabel.bottom = self.addButton.top - kScaleWidth(28);
}

@end
