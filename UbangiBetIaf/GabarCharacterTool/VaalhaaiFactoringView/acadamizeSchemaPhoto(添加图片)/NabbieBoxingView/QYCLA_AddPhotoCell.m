
#import "QYCLA_AddPhotoCell.h"

@interface QYCLA_AddPhotoCell ()
@property (nonatomic, weak) UIImageView *iconImageView;
@property (nonatomic, weak) UIButton *qyParm_deleteButton;
@end

@implementation QYCLA_AddPhotoCell

- (instancetype)initWithFrame:(CGRect)frame {
    
    if (self = [super initWithFrame:frame]) {
        
        [self qyFunc_cornerAllCornersWithCornerRadius:kScaleWidth(2)];
        
        [self qyFunc_setUpCell];
        
    }
    return self;
}

- (void)qyFunc_setUpCell {
    
    UIImageView *iconImageView = [[UIImageView alloc] init];
    iconImageView.contentMode = UIViewContentModeScaleAspectFill;
    [self.contentView addSubview:iconImageView];
    self.iconImageView = iconImageView;
    
    UIButton *qyParm_deleteButton = [[UIButton alloc] init];
    [qyParm_deleteButton setImage:[QYCLA_Image qyFunc_imageNamed:kHMD("photo_delete")] forState:UIControlStateNormal];

    [qyParm_deleteButton addTarget:self action:@selector(buttonClick) forControlEvents:UIControlEventTouchUpInside];
    [self.contentView addSubview:qyParm_deleteButton];
    self.qyParm_deleteButton = qyParm_deleteButton;
}

- (void)qyFunc_setCellDataWithModel:(QYCLA_AddPhotoModel *)model {
    
    if (model.isAdd == YES) {
        self.qyParm_deleteButton.hidden = YES;
    } else {
        self.qyParm_deleteButton.hidden = NO;
    }
    
    self.iconImageView.image = model.photoImage;
    self.iconImageView.frame = self.bounds;
}

- (void)buttonClick {
    
    if (self.qyParm_deleteHandler) {
        self.qyParm_deleteHandler();
    }
    
    
}


- (void)layoutSubviews {
    [super layoutSubviews];
    
    self.iconImageView.frame = self.bounds;
    
    CGFloat deleteButtonW = kScaleWidth(12);
    CGFloat deleteButtonH = kScaleWidth(12);
    CGFloat deleteButtonX = self.width - deleteButtonW - 5;
    CGFloat deleteButtonY = 5;
    self.qyParm_deleteButton.frame = CGRectMake(deleteButtonX, deleteButtonY, deleteButtonW, deleteButtonH);
}



@end
